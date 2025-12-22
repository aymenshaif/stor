import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/cart_model.dart';

class CustomCartList extends StatelessWidget {
  final CartModel cartModel;
  final void Function()? onDelete;

  const CustomCartList({Key? key, required this.cartModel, required this.onDelete})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Row(children: [
          // الصورة
          Container(
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10)
            ),
            padding: const EdgeInsets.all(5),
            child: Image.asset(
              cartModel.image!,
              height: 70,
              width: 70,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 10),
          
          // التفاصيل
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Get.locale?.languageCode == "ar" ? cartModel.productNameAr! : cartModel.productNameEn!,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "${cartModel.price} ر.ي",
                  style: const TextStyle(color: AppColors.primary, fontSize: 14),
                ),
                Text(
                  "الكمية: ${cartModel.quantity}", // يمكن استبدالها بعداد
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          
          // زر الحذف
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
          )
        ]),
      ),
    );
  }
}