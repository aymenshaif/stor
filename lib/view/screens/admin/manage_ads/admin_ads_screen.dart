import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_ads_controller.dart';

class AdminAdsScreen extends StatelessWidget {
  const AdminAdsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminAdsController());

    return Scaffold(
      appBar: AppBar(title: const Text("إدارة الإعلانات")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Get.find<AdminAdsController>().clearFields();
          showAddDialog(context);
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: GetBuilder<AdminAdsController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: controller.ads.length,
                itemBuilder: (context, index) {
                  final ad = controller.ads[index];
                  return Card(
                    child: ListTile(
                      leading: Image.asset(ad.image!, width: 50, errorBuilder: (c,o,s)=>const Icon(Icons.broken_image)),
                      title: Text(ad.title!),
                      subtitle: Text(ad.description!),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => controller.deleteData(ad.id!),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  void showAddDialog(BuildContext context) {
    final controller = Get.find<AdminAdsController>();
    Get.defaultDialog(
      title: "إضافة إعلان جديد",
      content: Column(
        children: [
          TextField(controller: controller.titleController, decoration: const InputDecoration(labelText: "عنوان الإعلان", border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: controller.bodyController, decoration: const InputDecoration(labelText: "الوصف", border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: controller.imageController, decoration: const InputDecoration(labelText: "مسار الصورة", hintText: "assets/images/...", border: OutlineInputBorder())),
        ],
      ),
      textConfirm: "add".tr,
      textCancel: "cancel".tr,
      confirmTextColor: Colors.white,
      onConfirm: () => controller.addData(),
    );
  }
}