import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_ads_controller.dart';

class AddAdScreen extends StatelessWidget {
  const AddAdScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // الحصول على الكنترولر (تم حقنه مسبقاً في الشاشة الرئيسية)
    final controller = Get.find<AdminAdsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("إضافة إعلان جديد"),
        centerTitle: true,
      ),
      body: GetBuilder<AdminAdsController>(
        builder: (controller) => Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === مساحة اختيار الصورة ===
                GestureDetector(
                  onTap: () {
                    controller.chooseImage();
                  },
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: controller.file != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.file(
                              controller.file!,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.add_a_photo,
                                  size: 50, color: Colors.grey),
                              SizedBox(height: 10),
                              Text("اضغط لاختيار صورة من المعرض",
                                  style: TextStyle(color: Colors.grey)),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 20),

                // === الحقول النصية ===
                TextField(
                  controller: controller.titleController,
                  decoration: const InputDecoration(
                    labelText: "عنوان الإعلان",
                    prefixIcon: Icon(Icons.title),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: controller.bodyController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "وصف الإعلان",
                    prefixIcon: Icon(Icons.description),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 30),

                // === زر الإضافة ===
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      controller.addData();
                    },
                    child: const Text(
                      "نشر الإعلان",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}