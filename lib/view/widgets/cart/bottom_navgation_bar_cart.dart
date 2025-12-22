import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';

class BottomNavgationBarCart extends StatelessWidget {
  final String price;
  final void Function()? onCheckout;

  const BottomNavgationBarCart({Key? key, required this.price, this.onCheckout})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
           BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))
        ]
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("total".tr,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              Text("$price ر.ي",
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 10),
          // زر إتمام الطلب
          MaterialButton(
            color: AppColors.secondary, // أصفر ذهبي
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: const EdgeInsets.symmetric(vertical: 10),
            minWidth: double.infinity,
            onPressed: onCheckout,
            child: Text("checkout".tr,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),
          )
        ],
      ),
    );
  }
}