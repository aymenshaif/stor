import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_image_display.dart'; 
import 'product_details_controller.dart'; 
import '../../screens/favorites/favorite_controller.dart'; // استدعاء للمزامنة

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ProductDetailsControllerImp controller = Get.put(ProductDetailsControllerImp());
    // نتأكد من وجود FavoriteController
    if(!Get.isRegistered<FavoriteController>()) Get.put(FavoriteController());

    return Scaffold(
      backgroundColor: Colors.white,
      // --- زر المفضلة في الشريط العلوي ---
      floatingActionButton: GetBuilder<FavoriteController>(
        builder: (favController) {
          bool isFav = favController.isFavorite[controller.productModel.id] ?? false;
          return FloatingActionButton(
            onPressed: () {
              favController.toggleFavorite(controller.productModel.id!);
            },
            backgroundColor: Colors.white,
            elevation: 5,
            child: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : AppColors.primary,
              size: 30,
            ),
          );
        }
      ),
      // ---------------------------------

      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: AppColors.primary,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.white,
                padding: const EdgeInsets.only(top: 50, bottom: 20),
                child: Hero(
                  tag: "${controller.productModel.id}",
                  child: CustomImageDisplay(
                    imagePath: controller.productModel.image!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    )
                  ]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      Get.locale?.languageCode == "ar" ? controller.productModel.nameAr! : controller.productModel.nameEn!,
                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        color: AppColors.primary, 
                        fontWeight: FontWeight.bold,
                        fontSize: 22
                      ),
                    ),
                    const SizedBox(height: 10),
                    
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Text("${controller.productModel.price} ر.ي", style: const TextStyle(fontSize: 24, color: AppColors.secondary, fontWeight: FontWeight.bold)),
                             if(controller.productModel.isDiscount == 1)
                              Container(
                                margin: const EdgeInsets.only(top: 5),
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(5)),
                                child: const Text("عرض خاص", style: TextStyle(fontSize: 10, color: Colors.white)),
                              ),
                          ],
                        ),
                        const Spacer(),
                        GetBuilder<ProductDetailsControllerImp>(
                          builder: (controller) => Container(
                            decoration: BoxDecoration(border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(15)),
                            child: Row(
                              children: [
                                IconButton(onPressed: controller.addCount, icon: const Icon(Icons.add, color: AppColors.primary)),
                                Text("${controller.countItems}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                IconButton(onPressed: controller.removeCount, icon: const Icon(Icons.remove, color: AppColors.grey)),
                              ],
                            ),
                          )
                        )
                      ],
                    ),
                    const SizedBox(height: 25),
                    Text("description".tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                    const SizedBox(height: 10),
                    Text(
                      Get.locale?.languageCode == "ar" ? controller.productModel.descriptionAr! : controller.productModel.descriptionEn!,
                      style: const TextStyle(fontSize: 15, color: Colors.grey, height: 1.6),
                    ),
                    const SizedBox(height: 80), 
                  ],
                ),
              )
            ]),
          )
        ],
      ),
      
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(10),
        height: 55,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 5
          ),
          onPressed: () {
            controller.addToCart();
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.shopping_cart_outlined, color: Colors.white),
              const SizedBox(width: 10),
              Text("add_to_cart".tr, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}