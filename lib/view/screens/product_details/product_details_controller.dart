import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/models/product_model.dart';
import '../cart/cart_controller.dart'; // استيراد كونترولر السلة

abstract class ProductDetailsController extends GetxController {
  void addCount();
  void removeCount();
  void addToCart();
}

class ProductDetailsControllerImp extends ProductDetailsController {
  
  // نحقن CartController للوصول لدواله
  CartController cartController = Get.find();

  late ProductModel productModel;
  int countItems = 1;

  @override
  void onInit() {
    if (Get.arguments['productModel'] != null) {
      productModel = Get.arguments['productModel'];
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
  addToCart() {
    // نستخدم الدالة المركزية في CartController
    // هي ستتكفل بالحساب وتحديث العداد في الناف بار
    cartController.add(productModel.id!, countItems);
    
    Get.back(); // العودة للخلف
  }
}