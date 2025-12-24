//C:\div\aymen\lib\view\screens\admin\manage_ads\admin_ads_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_colors.dart';
import 'add_ad_screen.dart'; // تأكد من استيراد الملف الجديد
import 'admin_ads_controller.dart';

class AdminAdsScreen extends StatelessWidget {
  const AdminAdsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminAdsController());

    return Scaffold(
      appBar: AppBar(title: const Text("إدارة الإعلانات")),
      
      // زر الانتقال لصفحة الإضافة
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Get.find<AdminAdsController>().clearFields();
          // الانتقال للصفحة المنفصلة بدلاً من الديالوج
          Get.to(() => const AddAdScreen());
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      
      body: GetBuilder<AdminAdsController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.separated( // استخدام separated لجمالية أكثر
                padding: const EdgeInsets.all(15),
                itemCount: controller.ads.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final ad = controller.ads[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),
                      // عرض الصورة: نفحص هل هي من Assets (قديمة) أم File (جديدة من المعرض)
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: ad.image!.contains("assets") 
                            ? Image.asset(ad.image!, width: 60, height: 60, fit: BoxFit.cover)
                            : Image.file(File(ad.image!), width: 60, height: 60, fit: BoxFit.cover, 
                                errorBuilder: (c,o,s) => const Icon(Icons.broken_image, size: 40)),
                      ),
                      title: Text(ad.title!, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(ad.description!, maxLines: 2, overflow: TextOverflow.ellipsis),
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
}