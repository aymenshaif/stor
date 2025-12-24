// App theme settings (Dark & Light)
import 'package:flutter/material.dart';
import 'package:get/get.dart'; // نحتاج GetX لبعض الخصائص إذا لزم الأمر مستقبلاً
import 'app_colors.dart';

class AppTheme {
  
  // --- إعدادات الوضع النهاري (Light Theme) ---
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true, // تفعيل Material 3 لتصميم عصري
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    
    // تعريف مخطط الألوان الشامل
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surfaceLight,
      error: AppColors.error,
      onPrimary: Colors.white, // لون النص فوق اللون الرئيسي
      onSecondary: Colors.black, // لون النص فوق اللون الثانوي
      onSurface: AppColors.textPrimaryLight, // لون النص فوق الخلفيات
    ),

    // تخصيص AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white, // لون الأيقونات والنص
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20, 
        fontWeight: FontWeight.bold, 
        fontFamily: 'Cairo', // سنضيف الخط لاحقاً
        color: Colors.white
      ),
    ),

    // تخصيص الأزرار (ElevatedButton)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      ),
    ),
    
    // تخصيص النصوص الافتراضي (لتقليل التكرار في الكود)
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimaryLight),
      bodyLarge: TextStyle(fontSize: 16, color: AppColors.textPrimaryLight),
      bodyMedium: TextStyle(fontSize: 14, color: AppColors.textSecondaryLight),
    ),
  );

  // --- إعدادات الوضع الليلي (Dark Theme) ---
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary, // نبقي الأزرق الملكي هو الأساس حتى في الوضع الليلي
      secondary: AppColors.secondary,
      surface: AppColors.surfaceDark,
      error: AppColors.error,
      onPrimary: Colors.white,
      onSurface: AppColors.textPrimaryDark,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.surfaceDark, // في الوضع الليلي الـ AppBar غالباً يكون بلون السطح
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: 20, 
        fontWeight: FontWeight.bold, 
        fontFamily: 'Cairo',
        color: Colors.white
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimaryDark),
      bodyLarge: TextStyle(fontSize: 16, color: AppColors.textPrimaryDark),
      bodyMedium: TextStyle(fontSize: 14, color: AppColors.textSecondaryDark),
    ),
  );
}