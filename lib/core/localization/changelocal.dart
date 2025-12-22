// Change local controller
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_theme.dart';
import '../services/settings_service.dart'; // الخدمة التي أنشأناها سابقاً

class LocaleController extends GetxController {
  
  // متغير اللغة الافتراضي
  Locale? language;
  
  // الوصول للخدمات التي أنشأناها
  SettingsService settingsService = Get.find();

  // دالة تغيير اللغة
  changeLang(String langcode) {
    Locale locale = Locale(langcode);
    settingsService.sharedPrefs.setString("lang", langcode);
    
    // تحديث لغة التطبيق فوراً
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    super.onInit();
    
    // قراءة اللغة المحفوظة
    String? sharedPrefLang = settingsService.sharedPrefs.getString("lang");
    
    if (sharedPrefLang == "ar") {
      language = const Locale("ar");
    } else if (sharedPrefLang == "en") {
      language = const Locale("en");
    } else {
      // إذا لم يكن هناك لغة محفوظة، نأخذ لغة الجهاز
      language = Locale(Get.deviceLocale!.languageCode);
    }
  }
}