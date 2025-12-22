import 'dart:io';
import 'package:aymen/data/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_categories_controller.dart';

class AdminAddCategoryScreen extends StatelessWidget {
  const AdminAddCategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن الكونترولر (تأكد أنه تم حقنه مسبقاً أو استخدم Get.find إذا كنت متأكداً)
    AdminCategoriesController controller = Get.find();
    
    CategoryModel? categoryToEdit;
    if (Get.arguments != null && Get.arguments['category'] != null) {
      categoryToEdit = Get.arguments['category'];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryToEdit == null ? "إضافة قسم" : "تعديل قسم"),
        centerTitle: true,
      ),
      body: GetBuilder<AdminCategoriesController>(
        builder: (controller) => Container(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: controller.formKey,
            child: ListView(
              children: [
                // --- مساحة اختيار الصورة ---
                InkWell(
                  onTap: () {
                    controller.chooseImage();
                  },
                  child: Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.primary)),
                    child: controller.file != null
                        ? Image.file(controller.file!, fit: BoxFit.cover)
                        : controller.currentImageUrl != null &&
                                controller.currentImageUrl!.isNotEmpty
                            ? (controller.currentImageUrl!.contains("assets")
                                ? Image.asset(controller.currentImageUrl!,
                                    fit: BoxFit.contain)
                                : Image.file(File(controller.currentImageUrl!),
                                    fit: BoxFit.cover))
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt,
                                      size: 50, color: AppColors.primary),
                                  Text("اضغط لاختيار صورة",
                                      style: TextStyle(color: AppColors.primary))
                                ],
                              ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // حقول النصوص
                TextFormField(
                  controller: controller.nameAr,
                  decoration: const InputDecoration(
                      labelText: "اسم القسم (عربي)", border: OutlineInputBorder()),
                  validator: (val) => val!.isEmpty ? "مطلوب" : null,
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: controller.nameEn,
                  decoration: const InputDecoration(
                      labelText: "اسم القسم (انجليزي)", border: OutlineInputBorder()),
                  validator: (val) => val!.isEmpty ? "مطلوب" : null,
                ),
                const SizedBox(height: 20),

                // زر الحفظ
                MaterialButton(
                  color: AppColors.primary,
                  textColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  onPressed: () {
                    if (categoryToEdit == null) {
                      controller.addData();
                    } else {
                      controller.editData(categoryToEdit.id!);
                    }
                  },
                  child: Text(categoryToEdit == null ? "إضافة" : "حفظ التعديلات"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}