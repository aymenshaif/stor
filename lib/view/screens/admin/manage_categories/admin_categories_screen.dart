import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_categories_controller.dart';

class AdminCategoriesScreen extends StatelessWidget {
  const AdminCategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminCategoriesController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("إدارة الأقسام"),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          // فتح نافذة الإضافة
          Get.find<AdminCategoriesController>().clearFields();
          showAddEditDialog(context, isEdit: false);
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: GetBuilder<AdminCategoriesController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.categories.isEmpty
                ? const Center(child: Text("لا توجد أقسام حالياً"))
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      final cat = controller.categories[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                            child: Image.asset(cat.image!, width: 40, errorBuilder: (c,o,s)=> const Icon(Icons.image)),
                          ),
                          title: Text(cat.nameAr!),
                          subtitle: Text(cat.nameEn!),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  controller.fillFields(cat);
                                  showAddEditDialog(context, isEdit: true, id: cat.id);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  Get.defaultDialog(
                                    title: "حذف",
                                    middleText: "هل أنت متأكد من حذف هذا القسم؟ سيتم حذف جميع المنتجات بداخله!",
                                    textConfirm: "نعم",
                                    textCancel: "لا",
                                    confirmTextColor: Colors.white,
                                    onConfirm: () {
                                      controller.deleteData(cat.id!);
                                      Get.back();
                                    }
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }

  // نافذة الحوار للإضافة والتعديل
  void showAddEditDialog(BuildContext context, {required bool isEdit, int? id}) {
    final controller = Get.find<AdminCategoriesController>();
    Get.defaultDialog(
      title: isEdit ? "تعديل قسم" : "إضافة قسم جديد",
      content: Column(
        children: [
          TextField(
            controller: controller.nameArController,
            decoration: const InputDecoration(labelText: "الاسم بالعربي", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: controller.nameEnController,
            decoration: const InputDecoration(labelText: "الاسم بالإنجليزي", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: controller.imageController,
            decoration: const InputDecoration(
              labelText: "مسار الصورة (Asset Path)", 
              hintText: "assets/images/store/mobile.png",
              border: OutlineInputBorder()
            ),
          ),
        ],
      ),
      textConfirm: "حفظ",
      textCancel: "إلغاء",
      confirmTextColor: Colors.white,
      onConfirm: () {
        if (isEdit) {
          controller.editData(id!);
        } else {
          controller.addData();
        }
      },
    );
  }
}