import 'package:aymen/view/widgets/custom_image_display.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_colors.dart';
// import '../../widgets/custom_image_display.dart'; // استيراد الويدجت الموحدة
import 'admin_categories_controller.dart';

class AdminCategoriesScreen extends StatelessWidget {
  const AdminCategoriesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminCategoriesController());

    return Scaffold(
      appBar: AppBar(title: const Text("إدارة الأقسام"), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Get.find<AdminCategoriesController>().goToAdd();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: GetBuilder<AdminCategoriesController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.categories.isEmpty
                ? const Center(child: Text("لا توجد أقسام"))
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      final cat = controller.categories[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          // استخدام CustomImageDisplay
                          leading: SizedBox(
                            width: 60,
                            height: 60,
                            child: CustomImageDisplay(
                                imagePath: cat.image!, fit: BoxFit.contain),
                          ),
                          title: Text(cat.nameAr!),
                          subtitle: Text(cat.nameEn!),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => controller.goToEdit(cat),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                   Get.defaultDialog(
                                    title: "حذف",
                                    middleText: "هل أنت متأكد من حذف القسم؟",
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
}