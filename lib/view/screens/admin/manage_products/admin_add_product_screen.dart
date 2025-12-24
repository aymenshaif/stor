import 'dart:io'; // لاستخدام File
import 'package:aymen/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_products_controller.dart';

class AdminAddProductScreen extends StatelessWidget {
  const AdminAddProductScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AdminProductsController controller = Get.find();
    ProductModel? productToEdit;
    if(Get.arguments != null && Get.arguments['product'] != null){
       productToEdit = Get.arguments['product'];
    }

    return Scaffold(
      appBar: AppBar(title: Text(productToEdit == null ? "إضافة منتج" : "تعديل منتج"), centerTitle: true),
      body: GetBuilder<AdminProductsController>(
        builder: (controller) => Container(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: controller.formKey,
            child: ListView(
              children: [
                // 1. مساحة اختيار الصورة (الأهم)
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
                      border: Border.all(color: AppColors.primary)
                    ),
                    child: controller.file != null 
                        // الحالة 1: تم اختيار صورة جديدة من المعرض
                        ? Image.file(controller.file!, fit: BoxFit.cover) 
                        : controller.currentImageUrl != null && controller.currentImageUrl!.isNotEmpty
                            // الحالة 2: نحن في وضع تعديل وهناك صورة قديمة
                            // هنا خدعة: الصورة القديمة قد تكون Asset أو File
                            ? (controller.currentImageUrl!.contains("assets") 
                                ? Image.asset(controller.currentImageUrl!, fit: BoxFit.contain)
                                : Image.file(File(controller.currentImageUrl!), fit: BoxFit.cover))
                            // الحالة 3: لا توجد صورة (وضع إضافة جديد)
                            : const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.camera_alt, size: 50, color: AppColors.primary),
                                  Text("اضغط لاختيار صورة", style: TextStyle(color: AppColors.primary))
                                ],
                              ),
                  ),
                ),
                
                const SizedBox(height: 20),

                // 2. اختيار القسم
                DropdownButtonFormField<int>(
                  decoration: const InputDecoration(labelText: "اختر القسم", border: OutlineInputBorder()),
                  value: controller.selectedCatId,
                  items: controller.dropdownList,
                  onChanged: (val) => controller.changeCat(val),
                ),
                const SizedBox(height: 15),

                // 3. الأسماء
                Row(children: [
                  Expanded(child: _buildTextField(controller.nameAr, "اسم عربي")),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField(controller.nameEn, "اسم انجليزي")),
                ]),
                const SizedBox(height: 15),

                // 4. الوصف
                _buildTextField(controller.descAr, "وصف (عربي)", maxLines: 3),
                const SizedBox(height: 10),
                _buildTextField(controller.descEn, "وصف (إنجليزي)", maxLines: 3),
                const SizedBox(height: 15),

                // 5. السعر
                _buildTextField(controller.price, "السعر", isNumber: true),
                const SizedBox(height: 15),

                // 6. الخيارات
                CheckboxListTile(
                  title: const Text("منتج مميز"),
                  activeColor: AppColors.primary,
                  value: controller.isFeatured,
                  onChanged: (val) => controller.changeFeatured(val!),
                ),
                CheckboxListTile(
                  title: const Text("تفعيل خصم"),
                  activeColor: AppColors.primary,
                  value: controller.isDiscount,
                  onChanged: (val) => controller.changeDiscount(val!),
                ),

                if (controller.isDiscount)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: _buildTextField(controller.discountPrice, "سعر بعد الخصم", isNumber: true),
                  ),

                const SizedBox(height: 20),
                
                MaterialButton(
                  color: AppColors.primary,
                  textColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  onPressed: () {
                    if (productToEdit == null) {
                      controller.addData();
                    } else {
                      controller.editData(productToEdit.id!);
                    }
                  },
                  child: Text(productToEdit == null ? "إضافة" : "حفظ التعديلات"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController myController, String label, {bool isNumber = false, int maxLines = 1}) {
    return TextFormField(
      controller: myController,
      keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
      maxLines: maxLines,
      validator: (val) => val!.isEmpty ? "مطلوب" : null,
      decoration: InputDecoration(
        labelText: label,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}