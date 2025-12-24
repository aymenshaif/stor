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

  // البيانات
  List<CartModel> data = [];
  double priceOrders = 0.0;
  int totalItemsCount = 0; // عداد العناصر للأيقونة في الناف بار

  // حقول إتمام الطلب
  TextEditingController? nameController;
  TextEditingController? addressController;
  TextEditingController? phoneController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    nameController = TextEditingController();
    addressController = TextEditingController();
    phoneController = TextEditingController();
    
    // ملء بيانات المستخدم تلقائياً
    nameController!.text = myServices.sharedPrefs.getString("username") ?? "";
    phoneController!.text = myServices.sharedPrefs.getString("phone") ?? "";
    
    view(); // جلب البيانات عند البدء
    super.onInit();
  }

  // --- دالة عرض السلة وحساب الإجمالي ---
  view() async {
    statusRequest = StatusRequest.loading;
    update();

    String userId = myServices.sharedPrefs.getString("id")!;

    // جلب البيانات وربطها مع جدول المنتجات للحصول على السعر والصورة والاسم
    String query = '''
      SELECT cart.*, products.name_ar, products.name_en, products.image, products.price 
      FROM cart 
      INNER JOIN products ON cart.product_id = products.id 
      WHERE cart.user_id = $userId
    ''';

    List<Map> response = await sqlDb.readData(query);

    data.clear();
    priceOrders = 0.0;
    totalItemsCount = 0;

    for (var item in response) {
      CartModel model = CartModel.fromJson(item as Map<String, dynamic>);
      data.add(model);
      
      // الحساب الدقيق: السعر * الكمية
      priceOrders += (model.price! * model.quantity!);
      totalItemsCount += model.quantity!; // نجمع عدد القطع الكلي
    }

    statusRequest = StatusRequest.success;
    update(); // هذا التحديث سيقوم بتحديث الرقم في الـ NavigationBar أيضاً
  }

  // --- دالة إضافة للسلة (مركزية) ---
  // نستخدم هذه الدالة من أي مكان في التطبيق (الرئيسية أو التفاصيل)
  add(int productId, int count) async {
    String userId = myServices.sharedPrefs.getString("id")!;
    
    // 1. فحص هل المنتج موجود مسبقاً؟
    List<Map> exists = await sqlDb.readData(
        "SELECT * FROM cart WHERE user_id = $userId AND product_id = $productId");

    if (exists.isNotEmpty) {
      // تحديث الكمية
      int currentQuantity = exists[0]['quantity'];
      int newQuantity = currentQuantity + count;
      await sqlDb.updateData(
          "UPDATE cart SET quantity = $newQuantity WHERE id = ${exists[0]['id']}");
    } else {
      // إضافة جديد
      await sqlDb.insertData(
          "INSERT INTO cart (user_id, product_id, quantity) VALUES ($userId, $productId, $count)");
    }
    
    // تحديث البيانات فوراً (لينعكس الرقم في السلة)
    view();
    
    Get.rawSnackbar(
      title: "نجاح",
      message: "تم تحديث السلة بنجاح",
      backgroundColor: Colors.green.withOpacity(0.9),
      borderRadius: 10,
      margin: const EdgeInsets.all(10),
      duration: const Duration(seconds: 1)
    );
  }

  // --- حذف عنصر ---
  delete(int id) async {
    await sqlDb.deleteData("DELETE FROM cart WHERE id = $id");
    view(); // إعادة الحساب
  }

  // --- إتمام الطلب ---
  checkout() async {
    if (formKey.currentState!.validate()) {
      if (data.isEmpty) {
        Get.snackbar("تنبيه", "السلة فارغة");
        return;
      }

      statusRequest = StatusRequest.loading;
      update();

      String userId = myServices.sharedPrefs.getString("id")!;
      
      // تجهيز تفاصيل الطلب
      String orderDetails = "";
      for (var item in data) {
        String name = Get.locale?.languageCode == "ar" ? item.productNameAr! : item.productNameEn!;
        orderDetails += "$name (x${item.quantity}), ";
      }

      String date = DateTime.now().toString().substring(0, 16); 
      
      // إدخال الطلب
      int response = await sqlDb.insertData('''
        INSERT INTO "orders" (user_id, customer_name, total_price, address, phone, details, status, date)
        VALUES ($userId, '${nameController!.text}', $priceOrders, '${addressController!.text}', '${phoneController!.text}', '$orderDetails', 0, '$date')
      ''');

      if (response > 0) {
        // تفريغ السلة
        await sqlDb.deleteData("DELETE FROM cart WHERE user_id = $userId");
        
        Get.back(); // إغلاق الـ BottomSheet
        
        Get.defaultDialog(
          title: "تم الطلب",
          middleText: "تم استلام طلبك بنجاح وسيتم التواصل معك قريباً.",
          confirmTextColor: Colors.white,
          onConfirm: () {
            Get.back(); 
            Get.offAllNamed(AppRoutes.home);
          }
        );
        // تحديث الواجهة لتصفير العداد
        view();
      }
    }
  }

  @override
  void dispose() {
    nameController?.dispose();
    addressController?.dispose();
    phoneController?.dispose();
    super.dispose();
  }
}