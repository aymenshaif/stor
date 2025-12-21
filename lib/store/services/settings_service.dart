import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService extends GetxService {
  static SettingsService get to => Get.find();

  late SharedPreferences _prefs;

  final RxBool isDarkMode = false.obs;
  final RxString localeCode = 'ar'.obs;

  Future<SettingsService> init() async {
    _prefs = await SharedPreferences.getInstance();

    // Load saved theme
    isDarkMode.value = _prefs.getBool('isDarkMode') ?? true;

    // Load saved locale
    localeCode.value = _prefs.getString('localeCode') ?? 'ar';

    Get.changeThemeMode(themeMode);
    Get.updateLocale(locale);

    return this;
  }

  Future<void> saveTheme(bool isDark) async {
    isDarkMode.value = isDark;
    await _prefs.setBool('isDarkMode', isDark);
  }

  Future<void> saveLocale(String code) async {
    localeCode.value = code;
    await _prefs.setString('localeCode', code);
  }

  bool getThemeMode() => isDarkMode.value;
  String getLocale() => localeCode.value;

  ThemeMode get themeMode => isDarkMode.value ? ThemeMode.dark : ThemeMode.light;

  Locale get locale => Locale(localeCode.value);
}
