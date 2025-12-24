// Entry point of the application
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/constants/app_theme.dart';
import 'core/localization/changelocal.dart';
import 'core/localization/translation.dart';
import 'core/services/settings_service.dart';
import 'routes.dart'; // استدعاء ملف المسارات

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // تشغيل الخدمات (SharedPreferences) قبل تشغيل التطبيق
  await Get.putAsync(() => SettingsService().init());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // حقن كونترولر اللغة
    LocaleController controller = Get.put(LocaleController());

    return GetMaterialApp(
      title: 'Al-Adrisi Phone',
      debugShowCheckedModeBanner: false,
      
      // --- Localization ---
      translations: MyTranslation(),
      locale: controller.language,
      
      // --- Theme ---
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: controller.settingsService.getThemeMode(), // الثيم المحفوظ
      
      // --- Routes & Middleware ---
      // نلغي home: ونستخدم getPages بدلاً منها
      initialRoute: "/", 
      getPages: routes, 
    );
  }
}