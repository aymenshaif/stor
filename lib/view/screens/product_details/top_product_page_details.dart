import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../view/screens/product_details/details_controller.dart';

class TopProductPageDetails extends GetView<DetailsControllerImp> {
  const TopProductPageDetails({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // الخلفية الملونة العلوية
        Container(
          height: 180,
          decoration: const BoxDecoration(
            color: AppColors.primary, // الأزرق الملكي
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
          ),
        ),

        Positioned(
          top: 30.0,
          right: Get.width / 8,
          left: Get.width / 8,
          child: Hero(
            tag: "${controller.productModel.id}",
            child: Image.asset(
              controller.productModel.image!,
              height: 250,
              fit: BoxFit.contain, // لضمان عدم قص الصورة
            ),
          ),
        )
      ],
    );
  }
}