import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/product_model.dart';
import '../../screens/favorites/favorite_controller.dart';
import '../../screens/product_details/product_details_controller.dart'; // للوصول لمنطق الإضافة
import '../custom_image_display.dart';

class ProductCard extends StatelessWidget {
  final ProductModel productModel;
  final void Function()? onTap;

  const ProductCard({
    Key? key,
    required this.productModel,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // التأكد من وجود الكنترولرات
    if (!Get.isRegistered<FavoriteController>()) Get.put(FavoriteController());
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. الصورة (مساحة كبيرة)
                Expanded(
                  flex: 6,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF9F9F9), // خلفية رمادية فاتحة جداً
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    child: Hero(
                      tag: "${productModel.id}",
                      child: CustomImageDisplay(
                        imagePath: productModel.image!,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                
                // 2. التفاصيل السفلية
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // الاسم
                        Text(
                          Get.locale?.languageCode == "ar" ? productModel.nameAr! : productModel.nameEn!,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black87),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        
                        // السعر وزر السلة الأصفر
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // السعر
                            Text(
                              "${productModel.price} ر.ي", 
                              style: const TextStyle(
                                color: AppColors.primary, 
                                fontWeight: FontWeight.w900, 
                                fontSize: 15
                              )
                            ),
                            
                            // --- زر السلة الأصفر (طلبك) ---
                            // سنقوم هنا بجعله يذهب للتفاصيل (لأن الإضافة المباشرة تسبب مشاكل الكمية)
                            // أو يمكنك جعله يضيف 1 مباشرة إذا أردت، لكن الأفضل فتح التفاصيل
                            InkWell(
                              onTap: onTap, // عند الضغط يفتح التفاصيل
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.secondary, // اللون الأصفر الثانوي
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.secondary.withOpacity(0.4),
                                      blurRadius: 5,
                                      offset: const Offset(0, 2)
                                    )
                                  ]
                                ),
                                child: const Icon(
                                  Icons.shopping_cart_outlined, 
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),

            // --- زر القلب (المفضلة) في الأعلى ---
            Positioned(
              top: 8,
              right: 8,
              child: GetBuilder<FavoriteController>(
                builder: (favController) {
                  bool isFav = favController.isFavorite[productModel.id] ?? false;
                  return InkWell(
                    onTap: () {
                      favController.toggleFavorite(productModel.id!);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                           BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 4)
                        ]
                      ),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : Colors.grey,
                        size: 20,
                      ),
                    ),
                  );
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}