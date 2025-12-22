import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_image_display.dart'; 
import 'product_details_controller.dart'; 

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن الكونترولر لمرة واحدة
    ProductDetailsControllerImp controller = Get.put(ProductDetailsControllerImp());

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // 1. الجزء العلوي (الصورة المتحركة)
          SliverAppBar(
            expandedHeight: 350,
            pinned: true, // يظل الشريط ظاهراً عند النزول
            backgroundColor: AppColors.primary,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.white,
                padding: const EdgeInsets.only(top: 50, bottom: 20),
                child: Hero(
                  // التاق يجب أن يكون فريداً ومطابقاً لما في الصفحة الرئيسية
                  tag: "${controller.productModel.id}",
                  child: CustomImageDisplay(
                    imagePath: controller.productModel.image!,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          
          // 2. محتوى التفاصيل
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                padding: const EdgeInsets.all(20),
                // تصميم الحواف الدائرية العلوية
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
                    // اسم المنتج
                    Text(
                      Get.locale?.languageCode == "ar" 
                          ? controller.productModel.nameAr! 
                          : controller.productModel.nameEn!,
                      style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        color: AppColors.primary, 
                        fontWeight: FontWeight.bold,
                        fontSize: 22
                      ),
                    ),
                    const SizedBox(height: 10),
                    
                    // السعر والخصم والعداد
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                             Text(
                              "${controller.productModel.price} ر.ي",
                              style: const TextStyle(fontSize: 24, color: AppColors.secondary, fontWeight: FontWeight.bold),
                            ),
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
                        
                        // عداد الكمية
                        GetBuilder<ProductDetailsControllerImp>(
                          builder: (controller) => Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(15)
                            ),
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
                    
                    // عنوان الوصف
                    Text(
                      "description".tr, 
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                    const SizedBox(height: 10),
                    
                    // نص الوصف
                    Text(
                      Get.locale?.languageCode == "ar" 
                          ? controller.productModel.descriptionAr! 
                          : controller.productModel.descriptionEn!,
                      style: const TextStyle(fontSize: 15, color: Colors.grey, height: 1.6),
                    ),
                    const SizedBox(height: 80), // مسافة فارغة في الأسفل
                  ],
                ),
              )
            ]),
          )
        ],
      ),
      
      // زر الإضافة للسلة (عائم في الأسفل)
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
              Text(
                "add_to_cart".tr,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}