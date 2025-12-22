import 'package:aymen/data/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_products_controller.dart';

class AdminAddProductScreen extends StatelessWidget {
  const AdminAddProductScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // الحصول على الكونترولر الموجود بالفعل
    AdminProductsController controller = Get.find();
    
    // التحقق هل نحن في وضع تعديل؟
    ProductModel? productToEdit;
    if(Get.arguments != null && Get.arguments['product'] != null){
       productToEdit = Get.arguments['product'];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(productToEdit == null ? "add_product".tr : "edit".tr),
        centerTitle: true,
      ),
      body: GetBuilder<AdminProductsController>(
        builder: (controller) => Container(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: controller.formKey,
            child: ListView(
              children: [
                // 1. اختيار القسم
                DropdownButtonFormField<int>(
                  decoration: const InputDecoration(
                    labelText: "اختر القسم",
                    border: OutlineInputBorder(),
                  ),
                  value: controller.selectedCatId,
                  items: controller.dropdownList,
                  onChanged: (val) => controller.changeCat(val),
                ),
                const SizedBox(height: 15),

                // 2. الأسماء
                Row(children: [
                  Expanded(child: _buildTextField(controller.nameAr, "product_name_ar".tr)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField(controller.nameEn, "product_name_en".tr)),
                ]),
                const SizedBox(height: 15),

                // 3. الوصف (TextArea)
                _buildTextField(controller.descAr, "وصف (عربي)", maxLines: 3),
                const SizedBox(height: 10),
                _buildTextField(controller.descEn, "وصف (إنجليزي)", maxLines: 3),
                const SizedBox(height: 15),

                // 4. السعر
                Row(children: [
                  Expanded(child: _buildTextField(controller.price, "price".tr, isNumber: true)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField(controller.image, "مسار الصورة")),
                ]),
                const SizedBox(height: 15),

                // 5. الخيارات (مميز / خصم)
                CheckboxListTile(
                  title: Text("featured_products".tr),
                  activeColor: AppColors.primary,
                  value: controller.isFeatured,
                  onChanged: (val) => controller.changeFeatured(val!),
                ),
                
                CheckboxListTile(
                  title: Text("discount".tr),
                  activeColor: AppColors.primary,
                  value: controller.isDiscount,
                  onChanged: (val) => controller.changeDiscount(val!),
                ),

                // 6. سعر الخصم (يظهر فقط إذا تم تفعيل الخصم)
                if (controller.isDiscount)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: _buildTextField(controller.discountPrice, "سعر بعد الخصم", isNumber: true),
                  ),

                const SizedBox(height: 20),
                
                // 7. زر الحفظ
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
                  child: Text(productToEdit == null ? "add_product".tr : "save".tr),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ودجت مساعد لإنشاء حقول النصوص
  Widget _buildTextField(TextEditingController myController, String label, {bool isNumber = false, int maxLines = 1}) {
    return TextFormField(
      controller: myController,
      keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
      maxLines: maxLines,
      validator: (val) {
        if (val!.isEmpty) return "مطلوب";
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}