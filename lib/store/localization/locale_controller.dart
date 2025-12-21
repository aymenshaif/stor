import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends GetxController {
  static const String _languageKey = 'language_code';

  var currentLocale = const Locale('ar').obs; // Default to Arabic

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString(_languageKey) ?? 'ar';
    currentLocale.value = Locale(savedLanguage);
    Get.updateLocale(currentLocale.value);
  }

  Future<void> changeLanguage(String languageCode) async {
    currentLocale.value = Locale(languageCode);
    Get.updateLocale(currentLocale.value);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, languageCode);
  }

  bool get isArabic => currentLocale.value.languageCode == 'ar';
  bool get isEnglish => currentLocale.value.languageCode == 'en';
}
