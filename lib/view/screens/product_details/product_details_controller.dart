import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';
import '../../../data/models/product_model.dart';

abstract class ProductDetailsController extends GetxController {
  void addCount();
  void removeCount();
  void addToCart();
}

class ProductDetailsControllerImp extends ProductDetailsController {
  // كائن قاعدة البيانات
  SqlDb sqlDb = SqlDb();
  // خدمات الوصول للذاكرة (لجلب معرف المستخدم)
  SettingsService myServices = Get.find();

  late ProductModel productModel;
  int countItems = 1; // العداد الافتراضي

  @override
  void onInit() {
    // استقبال بيانات المنتج الممررة من الصفحة السابقة
    if (Get.arguments['productModel'] != null) {
      productModel = Get.arguments['productModel'];
    } else {
      // احتياط في حال حدث خطأ في التمرير (لا يجب أن يحدث)
      Get.snackbar("خطأ", "لم يتم تمرير بيانات المنتج");
    }
    super.onInit();
  }

  @override
  addCount() {
    countItems++;
    update();
  }

  @override
  removeCount() {
    if (countItems > 1) {
      countItems--;
      update();
    }
  }

  @override
  addToCart() async {
    String userId = myServices.sharedPrefs.getString("id")!;
    int productId = productModel.id!;

    // 1. تحقق هل المنتج موجود مسبقاً في سلة هذا المستخدم؟
    List<Map> exists = await sqlDb.readData(
        "SELECT * FROM cart WHERE user_id = $userId AND product_id = $productId");

    if (exists.isNotEmpty) {
      // الحالة أ: المنتج موجود -> نقوم بتحديث الكمية فقط
      int currentQuantity = exists[0]['quantity'];
      int newQuantity = currentQuantity + countItems;
      await sqlDb.updateData(
          "UPDATE cart SET quantity = $newQuantity WHERE id = ${exists[0]['id']}");
    } else {
      // الحالة ب: المنتج غير موجود -> نضيف سطر جديد
      await sqlDb.insertData(
          "INSERT INTO cart (user_id, product_id, quantity) VALUES ($userId, $productId, $countItems)");
    }

    // 2. إغلاق الصفحة (العودة للمتجر)
    Get.back();

    // 3. إظهار رسالة نجاح أنيقة وغير مزعجة
    Get.rawSnackbar(
      messageText: const Text(
        "تمت الإضافة للسلة بنجاح",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
      backgroundColor: AppColors.primary.withOpacity(0.9),
      duration: const Duration(seconds: 1, milliseconds: 500),
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(20),
      borderRadius: 20,
      barBlur: 10,
    );
  }
}