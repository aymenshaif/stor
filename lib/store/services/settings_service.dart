import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ThemeModeOption {
  system,
  light,
  dark,
}

class SettingsService extends GetxService {
  static SettingsService get to => Get.find();

  late SharedPreferences _prefs;

  final Rx<ThemeModeOption> themeModeOption = ThemeModeOption.dark.obs;
  final RxString localeCode = 'ar'.obs;

  Future<SettingsService> init() async {
    _prefs = await SharedPreferences.getInstance();

    // Load saved theme option
    final savedTheme = _prefs.getString('themeModeOption');
    themeModeOption.value = ThemeModeOption.values.firstWhere(
      (e) => e.toString() == savedTheme,
      orElse: () => ThemeModeOption.dark,
    );

    // Load saved locale
    localeCode.value = _prefs.getString('localeCode') ?? 'ar';

    Get.changeThemeMode(themeMode);
    Get.updateLocale(locale);

    return this;
  }

  Future<void> saveThemeMode(ThemeModeOption option) async {
    themeModeOption.value = option;
    await _prefs.setString('themeModeOption', option.toString());
    Get.changeThemeMode(themeMode);
  }

  Future<void> saveLocale(String code) async {
    localeCode.value = code;
    await _prefs.setString('localeCode', code);
  }

  String getLocale() => localeCode.value;

  ThemeMode get themeMode {
    switch (themeModeOption.value) {
      case ThemeModeOption.system:
        return ThemeMode.system;
      case ThemeModeOption.light:
        return ThemeMode.light;
      case ThemeModeOption.dark:
        return ThemeMode.dark;
    }
  }

  Locale get locale => Locale(localeCode.value);
}
