import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/localization/changelocal.dart';
import '../../../core/services/settings_service.dart';

class SettingsController extends GetxController {
  // الوصول للخدمات والكونترولرات
  SettingsService myServices = Get.find();
  LocaleController localeController = Get.find();

  // متغير لحالة الـ Switch (هل الوضع داكن؟)
  bool isDarkMode = false;

  @override
  void onInit() {
    // قراءة الثيم المحفوظ لتحديد وضع الزر عند البدء
    String? theme = myServices.sharedPrefs.getString("theme");
    if (theme == "dark") {
      isDarkMode = true;
    } else {
      isDarkMode = false;
    }
    super.onInit();
  }

  // 1. تغيير الثيم (Light / Dark)
  changeTheme(bool val) {
    isDarkMode = val;
    ThemeMode mode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    
    // تغيير الثيم فوراً في التطبيق
    Get.changeThemeMode(mode);
    
    // حفظ التفضيل في الذاكرة
    myServices.saveTheme(mode);
    update();
  }

  // 2. تغيير اللغة
  changeLanguage(String langCode) {
    localeController.changeLang(langCode);
    Get.back(); // إغلاق النافذة المنبثقة
  }

  // 3. تسجيل الخروج
  logout() {
    Get.defaultDialog(
      title: "تنبيه",
      middleText: "هل أنت متأكد من تسجيل الخروج؟",
      textConfirm: "نعم",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      onConfirm: () {
        // مسح كل البيانات المحفوظة (Login, ID, Role...)
        myServices.sharedPrefs.clear();
        
        // الانتقال لصفحة تسجيل الدخول وإزالة كل الصفحات السابقة من الذاكرة
        Get.offAllNamed(AppRoutes.login);
      },
    );
  }
}