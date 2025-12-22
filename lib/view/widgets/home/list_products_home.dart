import 'package:aymen/view/screens/favorites/favorite_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/product_model.dart';
// import '../../screens/favorite/favorite_controller.dart';
import '../../screens/home/home_controller.dart';
import 'product_card.dart';

class ListProductsHome extends GetView<HomeControllerImp> {
  const ListProductsHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن كونترولر المفضلة لضمان وجوده
    Get.put(FavoriteController());

    return GridView.builder(
      shrinkWrap: true, // مهم جداً داخل ListView
      physics: const NeverScrollableScrollPhysics(), // لتعطيل السكرول الداخلي والاعتماد على الرئيسي
      itemCount: controller.products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: 0.7), // نسبة العرض للطول
      itemBuilder: (BuildContext context, int index) {
        // هنا التصحيح: تغليف البطاقة بـ GetBuilder وتأكدنا من إغلاق الأقواس
        return GetBuilder<FavoriteController>(
          builder: (favController) {
            // نأخذ المنتج الحالي
            ProductModel product = controller.products[index];
            
            // نتحقق هل هو مفضل أم لا من كونترولر المفضلة
            bool isFav = favController.isFavorite[product.id] ?? false;

            return ProductCard(
              productModel: product,
              onTap: () {
                controller.goToProductDetails(product);
              },
              // تمرير حالة المفضلة
              isActive: isFav,
              // دالة التبديل عند الضغط على القلب
              onFavorite: () {
                favController.toggleFavorite(product.id!);
              },
            );
          },
        );
      },
    );
  }
}