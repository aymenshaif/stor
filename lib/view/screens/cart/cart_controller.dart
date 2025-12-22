import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';
import '../../../data/models/cart_model.dart';

class CartController extends GetxController {
  SqlDb sqlDb = SqlDb();
  SettingsService myServices = Get.find();

  // بيانات السلة
  List<CartModel> data = [];
  double priceOrders = 0.0;
  
  // حقول إتمام الطلب
  TextEditingController? addressController;
  TextEditingController? phoneController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    addressController = TextEditingController();
    phoneController = TextEditingController();
    // ملء رقم الهاتف تلقائياً من البيانات المحفوظة لتسهيل الأمر على المستخدم
    phoneController!.text = myServices.sharedPrefs.getString("phone") ?? "";
    view();
    super.onInit();
  }

  view() async {
    statusRequest = StatusRequest.loading;
    update();

    String userId = myServices.sharedPrefs.getString("id")!;

    // جلب البيانات مع دمج الجداول
    String query = '''
      SELECT cart.*, products.name_ar, products.name_en, products.image, products.price 
      FROM cart 
      INNER JOIN products ON cart.product_id = products.id 
      WHERE cart.user_id = $userId
    ''';

    List<Map> response = await sqlDb.readData(query);

    data.clear();
    priceOrders = 0.0;

    for (var item in response) {
      CartModel model = CartModel.fromJson(item as Map<String, dynamic>);
      data.add(model);
      priceOrders += (model.price! * model.quantity!);
    }

    statusRequest = StatusRequest.success;
    update();
  }

  delete(int id) async {
    await sqlDb.deleteData("DELETE FROM cart WHERE id = $id");
    view(); 
  }

  // --- دالة إتمام الطلب (Checkout) ---
  checkout() async {
    if (formKey.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      String userId = myServices.sharedPrefs.getString("id")!;
      
      // 1. تجهيز تفاصيل الطلب كنص (للمشرف)
      // مثال: "ايفون (2), لابتوب (1)"
      String orderDetails = "";
      for (var item in data) {
        String name = Get.locale?.languageCode == "ar" ? item.productNameAr! : item.productNameEn!;
        orderDetails += "$name (${item.quantity}), ";
      }

      // 2. إدخال الطلب في جدول orders
      // الحالة الافتراضية: 'pending' (قيد الانتظار)
      String date = DateTime.now().toString().substring(0, 16); // التاريخ والوقت
      
      int response = await sqlDb.insertData('''
        INSERT INTO "orders" (user_id, total_price, address, phone, details, status, date)
        VALUES ($userId, $priceOrders, '${addressController!.text}', '${phoneController!.text}', '$orderDetails', 'pending', '$date')
      ''');

      if (response > 0) {
        // 3. نجاح الطلب -> تصفير السلة
        await sqlDb.deleteData("DELETE FROM cart WHERE user_id = $userId");
        
        // إغلاق الـ BottomSheet
        Get.back(); 
        
        // إظهار رسالة نجاح والعودة للرئيسية
        Get.defaultDialog(
          title: "تم الطلب بنجاح",
          middleText: "شكراً لثقتك بنا! سيتم التواصل معك قريباً لتوصيل الطلب.",
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back(); // إغلاق الديالوج
            Get.offAllNamed(AppRoutes.home); // العودة للبداية وتصفير الذاكرة
          }
        );
      }
    }
  }

  @override
  void dispose() {
    addressController!.dispose();
    phoneController!.dispose();
    super.dispose();
  }
}