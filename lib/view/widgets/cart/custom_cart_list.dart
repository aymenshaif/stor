import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/cart_model.dart';
import '../custom_image_display.dart'; // استدعاء المكون الجديد

class CustomCartList extends StatelessWidget {
  final CartModel cartModel;
  final void Function()? onDelete;

  const CustomCartList({Key? key, required this.cartModel, this.onDelete}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            // --- الصورة في السلة ---
            SizedBox(
              width: 80,
              height: 80,
              child: CustomImageDisplay(
                imagePath: cartModel.image!, // تأكد أن الموديل يحتوي على Image في جملة الـ Join
                fit: BoxFit.cover,
                backgroundColor: AppColors.grey.withOpacity(0.1),
              ),
            ),
            // ---------------------
            
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Get.locale?.languageCode == 'ar' ? cartModel.productNameAr! : cartModel.productNameEn!,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${cartModel.price} ر.ي",
                    style: const TextStyle(color: AppColors.primary, fontSize: 14),
                  ),
                  Text(
                    "العدد: ${cartModel.quantity}",
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onDelete, 
              icon: const Icon(Icons.delete_outline, color: Colors.red)
            )
          ],
        ),
      ),
    );
  }
}