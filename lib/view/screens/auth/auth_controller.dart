// Auth controller
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart'; // الملف الذي أنشأناه قبل قليل
import '../../../core/constants/app_routes.dart';
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';

abstract class AuthController extends GetxController {
  login();
  signUp();
  goToSignUp();
  goToLogin();
  showPassword();
}

class AuthControllerImp extends AuthController {
  
  // --- Controllers for Text Fields ---
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController username;
  late TextEditingController phone;

  // --- State Management Variables ---
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  StatusRequest statusRequest = StatusRequest.none;
  bool isShowPassword = true;

  // --- Dependencies ---
  SqlDb sqlDb = SqlDb();
  SettingsService settingsService = Get.find(); // للوصول للذاكرة المؤقتة

  // --- Show/Hide Password ---
  @override
  showPassword() {
    isShowPassword = !isShowPassword;
    update(); // تحديث الواجهة لتغيير شكل العين
  }

  // ===========================================================================
  // 1. LOGIN LOGIC (تسجيل الدخول)
  // ===========================================================================
  @override
  login() async {
    // 1. التحقق من صحة الفورم (هل الحقول فارغة؟ هل الإيميل صحيح؟)
    var formData = formstate.currentState;
    if (formData!.validate()) {
      
      // 2. تغيير الحالة إلى "جاري التحميل"
      statusRequest = StatusRequest.loading;
      update(); 

      // 3. الاستعلام من قاعدة البيانات
      // نبحث عن مستخدم يطابق الإيميل وكلمة المرور
      String query = "SELECT * FROM users WHERE email = '${email.text}' AND password = '${password.text}'";
      List<Map> response = await sqlDb.readData(query);

      // 4. معالجة النتيجة
      statusRequest = StatusRequest.none; // إيقاف التحميل
      update();

      if (response.isEmpty) {
        // --- حالة الفشل: البيانات غير صحيحة ---
        Get.defaultDialog(
          title: "تنبيه", 
          middleText: "البريد الإلكتروني أو كلمة المرور غير صحيحة",
          confirmTextColor: Colors.white,
          onConfirm: () => Get.back()
        );
        statusRequest = StatusRequest.failure;
      } else {
        // --- حالة النجاح: البيانات صحيحة ---
        
        // جلب البيانات من النتيجة
        String userId = response[0]['id'].toString();
        String userRole = response[0]['role']; // admin OR user
        String userName = response[0]['username'];
        String userPhone = response[0]['phone'];
        String userEmail = response[0]['email'];

        // حفظ الجلسة (Session) في الهاتف
        settingsService.sharedPrefs.setString("id", userId);
        settingsService.sharedPrefs.setString("role", userRole);
        settingsService.sharedPrefs.setString("username", userName);
        settingsService.sharedPrefs.setString("phone", userPhone);
        settingsService.sharedPrefs.setString("email", userEmail);
        settingsService.sharedPrefs.setBool("isLogin", true); // علامة الدخول

        // التوجيه الذكي (Smart Routing)
        if (userRole == "admin") {
          Get.offNamed(AppRoutes.adminHome); // لوحة المشرف
        } else {
          Get.offNamed(AppRoutes.home); // المتجر للعميل
        }
      }
    }
  }

  // ===========================================================================
  // 2. SIGN UP LOGIC (إنشاء حساب)
  // ===========================================================================
  @override
  signUp() async {
    var formData = formstate.currentState;
    if (formData!.validate()) {
      
      statusRequest = StatusRequest.loading;
      update();

      // 1. التحقق أولاً: هل البريد الإلكتروني موجود مسبقاً؟
      List<Map> checkEmail = await sqlDb.readData("SELECT * FROM users WHERE email = '${email.text}'");
      
      if (checkEmail.isNotEmpty) {
        statusRequest = StatusRequest.none;
        update();
        Get.defaultDialog(
          title: "تنبيه", 
          middleText: "البريد الإلكتروني مسجل بالفعل، حاول تسجيل الدخول",
          confirmTextColor: Colors.white,
          onConfirm: () => Get.back()
        );
        return; // إيقاف العملية
      }

      // 2. إنشاء الحساب الجديد
      // role افتراضياً هو 'user'
      String insertQuery = '''
        INSERT INTO "users" (username, email, password, phone)
        VALUES ('${username.text}', '${email.text}', '${password.text}', '${phone.text}')
      ''';
      
      int response = await sqlDb.insertData(insertQuery);

      statusRequest = StatusRequest.none;
      update();

      if (response > 0) {
        // نجاح الإنشاء
        Get.defaultDialog(
          title: "تهانينا", 
          middleText: "تم إنشاء الحساب بنجاح! يمكنك الآن تسجيل الدخول",
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back(); // إغلاق التنبيه
            goToLogin(); // الذهاب لصفحة الدخول
          }
        );
      } else {
        // فشل غامض (نادر الحدوث مع Sqflite)
        Get.defaultDialog(
          title: "خطأ", 
          middleText: "حدث خطأ غير متوقع، حاول مرة أخرى"
        );
      }
    }
  }

  // ===========================================================================
  // Navigation & Lifecycle
  // ===========================================================================
  @override
  void onInit() {
    // تهيئة المتحكمات عند بدء الشاشة
    email = TextEditingController();
    password = TextEditingController();
    username = TextEditingController();
    phone = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    // تنظيف الذاكرة عند إغلاق الشاشة
    email.dispose();
    password.dispose();
    username.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  goToSignUp() {
    // مسح الحقول قبل الانتقال (اختياري)
    email.clear();
    password.clear();
    Get.offNamed(AppRoutes.register);
  }

  @override
  goToLogin() {
    email.clear();
    password.clear();
    Get.offNamed(AppRoutes.login);
  }
}