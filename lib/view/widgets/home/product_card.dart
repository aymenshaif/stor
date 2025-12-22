import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel productModel;
  final void Function()? onTap;
  final bool isActive; 
  final void Function()? onFavorite;

  const ProductCard({
    super.key, 
    required this.productModel, 
    this.onTap, 
    this.isActive = false, // القيمة الافتراضية
    this.onFavorite
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        color: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Hero( // لأنيميشن جميل عند الانتقال للتفاصيل
                    tag: "${productModel.id}",
                    child: Image.asset(
                      productModel.image!,
                      height: 100,
                      fit: BoxFit.contain,
                      errorBuilder: (c,o,s)=> const Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    Get.locale?.languageCode == "ar" ? productModel.nameAr! : productModel.nameEn!,
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  // السعر والعملة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text(
                        "${productModel.price} ${'currency'.tr}",
                        style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: "sans"),
                      ),
                      // زر الإضافة (أيقونة صغيرة)
                      const Icon(Icons.add_shopping_cart, color: AppColors.primary),
                    ],
                  )
                ],
              ),
            ),

            Positioned(
              top: 5,
              right: 5,
              child: IconButton(
                onPressed: onFavorite, // عند الضغط
                icon: Icon(
                  isActive ? Icons.favorite : Icons.favorite_border,
                  color: isActive ? Colors.red : AppColors.grey,
                )
              ),
            ),


            // شريط الخصم (إذا وجد)
            if (productModel.isDiscount == 1)
              Positioned(
                top: 4,
                left: 4,
                child: Image.asset("assets/images/img_static/002-sale-tag.png", width: 40)
              )
          ],
        ),
      ),
    );
  }
}