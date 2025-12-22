// Settings screen (language, theme)
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_images.dart';
import 'settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(SettingsController());
    
    return Scaffold(
      appBar: AppBar(title: Text("settings".tr), centerTitle: true),
      body: GetBuilder<SettingsController>(
        builder: (controller) => ListView(
          padding: const EdgeInsets.all(15),
          children: [
            // 1. بطاقة المستخدم (Profile Card)
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.primary, // الأزرق الملكي
                borderRadius: BorderRadius.circular(15)
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage(AppImages.avatar), // صورة افتراضية
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // جلب الاسم من الذاكرة، أو عرض "User" كاحتياط
                        controller.myServices.sharedPrefs.getString("username") ?? "User",
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      Text(
                        controller.myServices.sharedPrefs.getString("email") ?? "",
                        style: const TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 20),

            // 2. تغيير الثيم (Dark Mode)
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: SwitchListTile(
                title: Text("dark_mode".tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                secondary: const Icon(Icons.dark_mode_outlined, color: AppColors.primary),
                activeColor: AppColors.primary,
                value: controller.isDarkMode,
                onChanged: (val) {
                  controller.changeTheme(val);
                },
              ),
            ),

            const SizedBox(height: 10),

            // 3. تغيير اللغة
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                title: Text("choose_lang".tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                leading: const Icon(Icons.language_outlined, color: AppColors.primary),
                trailing: const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey),
                onTap: () {
                  // فتح نافذة سفلية لاختيار اللغة
                  Get.bottomSheet(
                    Container(
                      padding: const EdgeInsets.all(20),
                      height: 200,
                      decoration: BoxDecoration(
                        color: Get.isDarkMode ? AppColors.backgroundDark : Colors.white,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20))
                      ),
                      child: Column(
                        children: [
                          Text("choose_lang".tr, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 20),
                          ListTile(
                            leading: const Text("🇸🇦", style: TextStyle(fontSize: 25)),
                            title: const Text("العربية"),
                            onTap: () => controller.changeLanguage("ar"),
                          ),
                          ListTile(
                            leading: const Text("🇺🇸", style: TextStyle(fontSize: 25)),
                            title: const Text("English"),
                            onTap: () => controller.changeLanguage("en"),
                          ),
                        ],
                      ),
                    )
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // زر طلباتي الجديد
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                title: Text("my_orders".tr, style: const TextStyle(fontWeight: FontWeight.bold)),
                leading: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary),
                trailing: const Icon(Icons.arrow_forward_ios, size: 15, color: Colors.grey),
                onTap: () {
                   Get.toNamed("/orders");
                },
              ),
            ),

            const SizedBox(height: 10),




            // 4. تسجيل الخروج
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                title: const Text("تسجيل الخروج", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
                leading: const Icon(Icons.logout, color: Colors.red),
                onTap: () {
                  controller.logout();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}