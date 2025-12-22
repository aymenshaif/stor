import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../widgets/home/product_card.dart'; // إعادة استخدام
import 'favorite_controller.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن الكونترولر (إذا لم يكن محقوناً مسبقاً)
    Get.put(FavoriteController());

    return Scaffold(
      appBar: AppBar(title: Text("favorites".tr), centerTitle: true),
      body: GetBuilder<FavoriteController>(
        builder: (controller) => controller.data.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.favorite_border, size: 100, color: AppColors.grey),
                    const SizedBox(height: 20),
                    const Text("لا توجد منتجات مفضلة", style: TextStyle(fontSize: 18, color: Colors.grey)),
                  ],
                ),
              )
            : GridView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: controller.data.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, childAspectRatio: 0.7),
                itemBuilder: (context, index) {
                  return ProductCard(
                    productModel: controller.data[index],
                    // عند الضغط نذهب للتفاصيل
                    onTap: () {
                      Get.toNamed(AppRoutes.productDetails, 
                        arguments: {"productModel": controller.data[index]}
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}