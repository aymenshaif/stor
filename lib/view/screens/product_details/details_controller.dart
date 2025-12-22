// Details controller
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../../../core/class/status_request.dart';
import '../../../data/database/sqldb.dart';
import '../../../core/services/settings_service.dart';

abstract class DetailsController extends GetxController {
  add();
  remove();
  addToCart();
}

class DetailsControllerImp extends DetailsController {
  
  late ProductModel productModel;
  
  // عداد الكمية
  int countItems = 1;
  
  StatusRequest statusRequest = StatusRequest.none;
  SqlDb sqlDb = SqlDb();
  SettingsService settingsService = Get.find();

  @override
  void onInit() {
    // استقبال بيانات المنتج الممررة من الصفحة السابقة
    productModel = Get.arguments['productModel'];
    super.onInit();
  }

  @override
  add() {
    countItems++;
    update();
  }

  @override
  remove() {
    if (countItems > 1) {
      countItems--;
      update();
    }
  }

  @override
  addToCart() async {
    statusRequest = StatusRequest.loading;
    update();

    // جلب الـ ID الخاص بالمستخدم الحالي
    String userId = settingsService.sharedPrefs.getString("id")!;
    
    // إضافة المنتج لجدول السلة
    // نتحقق أولاً هل المنتج موجود مسبقاً في السلة؟
    List<Map> checkCart = await sqlDb.readData(
      "SELECT * FROM cart WHERE user_id = $userId AND product_id = ${productModel.id}"
    );

    if (checkCart.isNotEmpty) {
      // إذا موجود، نزيد الكمية
      int currentQty = checkCart[0]['quantity'];
      int newQty = currentQty + countItems;
      await sqlDb.updateData(
        "UPDATE cart SET quantity = $newQty WHERE id = ${checkCart[0]['id']}"
      );
    } else {
      // إذا غير موجود، نضيف سطر جديد
      await sqlDb.insertData('''
        INSERT INTO cart (user_id, product_id, quantity)
        VALUES ($userId, ${productModel.id}, $countItems)
      ''');
    }

    statusRequest = StatusRequest.success;
    update();
    
    Get.snackbar(
      "نجاح", 
      "تمت إضافة المنتج للسلة",
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM
    );
  }
}