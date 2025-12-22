import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/product_model.dart';
import '../custom_image_display.dart'; // استدعاء المكون الجديد

class ProductCard extends StatelessWidget {
  final ProductModel productModel;
  final void Function()? onTap;
  final bool isActive;
  final void Function()? onFavorite;

  const ProductCard({
    Key? key,
    required this.productModel,
    this.onTap,
    this.isActive = false,
    this.onFavorite,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.all(5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // --- استبدال الصورة هنا ---
                Expanded(
                  flex: 3,
                  child: Hero(
                    tag: "${productModel.id}",
                    child: CustomImageDisplay(
                      imagePath: productModel.image!,
                      width: double.infinity,
                      fit: BoxFit.contain, // لجعل الصورة كاملة الوضوح
                    ),
                  ),
                ),
                // -------------------------
                
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Get.locale?.languageCode == "ar" 
                              ? productModel.nameAr! 
                              : productModel.nameEn!,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold, 
                            fontSize: 14,
                            color: Colors.black87
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${productModel.price}",
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 16
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text("ر.ي", style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            
            // زر المفضلة
            if (onFavorite != null)
              Positioned(
                top: 5,
                right: 5,
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.8),
                  radius: 18,
                  child: IconButton(
                    onPressed: onFavorite,
                    icon: Icon(
                      isActive ? Icons.favorite : Icons.favorite_border,
                      color: isActive ? Colors.red : AppColors.grey,
                      size: 20,
                    ),
                  ),
                ),
              ),
              
            // شريط الخصم (إضافي جمالي)
            if (productModel.isDiscount == 1)
              Positioned(
                top: 10,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(topRight: Radius.circular(10), bottomRight: Radius.circular(10))
                  ),
                  child: const Text("خصم", style: TextStyle(color: Colors.white, fontSize: 10)),
                ),
              )
          ],
        ),
      ),
    );
  }
}