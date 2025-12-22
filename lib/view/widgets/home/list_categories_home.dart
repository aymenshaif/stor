import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/category_model.dart';
import '../../screens/home/home_controller.dart';

class ListCategoriesHome extends GetView<HomeControllerImp> {
  const ListCategoriesHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(width: 10),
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
                color: AppColors.primary.withOpacity(0.1), // خلفية خفيفة جداً
                borderRadius: BorderRadius.circular(20)),
            height: 70,
            width: 70,
            padding: const EdgeInsets.all(10),
            child: Image.asset(
                categoriesModel.image!, 
                color: AppColors.primary // تلوين الأيقونة بالأزرق الملكي
            ), 
          ),
          Text(
            // نعرض الاسم حسب لغة التطبيق
            Get.locale?.languageCode == "ar" ? categoriesModel.nameAr! : categoriesModel.nameEn!,
            style: const TextStyle(fontSize: 13, color: AppColors.textPrimaryLight),
          )
        ],
      ),
    );
  }
}