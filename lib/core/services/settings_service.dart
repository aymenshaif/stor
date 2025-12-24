import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService extends GetxService {
  late SharedPreferences sharedPrefs;

  Future<SettingsService> init() async {
    sharedPrefs = await SharedPreferences.getInstance();
    return this;
  }

  // دالة لقراءة الثيم المحفوظ
  ThemeMode getThemeMode() {
    String? theme = sharedPrefs.getString('theme');
    if (theme == 'dark') {
      return ThemeMode.dark;
    } else if (theme == 'light') {
      return ThemeMode.light;
    }
    return ThemeMode.system; // الافتراضي حسب الهاتف
  }

  // دالة لحفظ الثيم
  Future<void> saveTheme(ThemeMode themeMode) async {
    String mode = themeMode == ThemeMode.dark ? 'dark' : 'light';
    await sharedPrefs.setString('theme', mode);
  }
}