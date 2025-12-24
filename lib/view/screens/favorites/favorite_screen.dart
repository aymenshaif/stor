import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/home/product_card.dart'; // نستخدم نفس البطاقة الجميلة
import 'favorite_controller.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text("favorites".tr, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: GetBuilder<FavoriteController>(
          builder: (controller) => controller.statusRequest == StatusRequest.loading
              ? const Center(child: CircularProgressIndicator())
              : controller.data.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite_border, size: 80, color: Colors.grey[300]),
                          const SizedBox(height: 10),
                          const Text("لا توجد مفضلة حالياً", style: TextStyle(fontSize: 18, color: Colors.grey)),
                        ],
                      ),
                    )
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemCount: controller.data.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.7, // نفس نسبة Home
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                      ),
                      itemBuilder: (context, index) {
                        return ProductCard(
                          productModel: controller.data[index],
                          onTap: () {
                            // الذهاب للتفاصيل
                             Get.toNamed('/productdetails', arguments: {
                                "productModel": controller.data[index]
                             });
                          },
                        );
                      },
                    ),
        ),
      ),
    );
  }
}