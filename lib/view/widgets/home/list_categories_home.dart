import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/category_model.dart';
import '../../screens/home/home_controller.dart';
import '../custom_image_display.dart'; // ضروري جداً

class ListCategoriesHome extends GetView<HomeControllerImp> {
  const ListCategoriesHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110, // زدنا الارتفاع قليلاً
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        separatorBuilder: (context, index) => const SizedBox(width: 15),
        itemCount: controller.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Categories(
            categoriesModel: controller.categories[index],
            i: index,
          );
        },
      ),
    );
  }
}

class Categories extends GetView<HomeControllerImp> {
  final CategoryModel categoriesModel;
  final int? i;
  const Categories({Key? key, required this.categoriesModel, required this.i})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed("/items", arguments: {
          "categoryModel": categoriesModel
        });
      },
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.05),
              borderRadius: BorderRadius.circular(50), // شكل دائري كامل
              border: Border.all(color: AppColors.primary.withOpacity(0.2), width: 1)
            ),
            height: 70,
            width: 70,
            padding: const EdgeInsets.all(12), // حشوة داخلية للصورة
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: CustomImageDisplay(
                imagePath: categoriesModel.image!,
                fit: BoxFit.cover,
                // هنا نستخدم لون أيقونة فقط إذا كانت الصورة أيقونة شفافة، وإلا نتركها بطبيعتها
                // إذا كانت الصور ملونة، احذف خاصية color أدناه
                // backgroundColor: Colors.transparent, 
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            Get.locale?.languageCode == "ar" ? categoriesModel.nameAr! : categoriesModel.nameEn!,
            style: const TextStyle(
              fontSize: 13, 
              color: AppColors.textPrimaryLight, 
              fontWeight: FontWeight.w600
            ),
          )
        ],
      ),
    );
  }
}