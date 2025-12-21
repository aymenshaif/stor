import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constanes/constans.dart';

class AppTheme {
  // --- Light Theme ---
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true, // تفعيل Material 3 لتصميم أحدث
        brightness: Brightness.light,
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: const Color(0xFFF1E6FF), // لونك البنفسجي الفاتح
        cardColor: Colors.white,
        
        // إعداد نظام الألوان (مهم جداً في Flutter الجديد)
        colorScheme: ColorScheme.light(
          primary: kPrimaryColor,
          secondary: kPrimaryColor,
          surface: Colors.white,
        ),

        // الخطوط للوضع النهاري
        textTheme: GoogleFonts.almaraiTextTheme(ThemeData.light().textTheme).apply(
          bodyColor: kTextColor,
          displayColor: kTextColor,
        ),

        appBarTheme: AppBarTheme(
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true, // توسيط العنوان
        ),
        
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: kPrimaryColor),
          ),
        ),
      );

  // --- Dark Theme ---
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: const Color(0xFF121212), // أسود فحمي مريح للعين
        cardColor: const Color(0xFF1E1E1E), // رمادي داكن للكروت
        
        colorScheme: ColorScheme.dark(
          primary: kPrimaryColor,
          secondary: kPrimaryColor,
          surface: const Color(0xFF1E1E1E),
        ),

        // الخطوط للوضع الليلي (تمرير ThemeData.dark لضمان الأساس الصحيح)
        textTheme: GoogleFonts.almaraiTextTheme(ThemeData.dark().textTheme).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E), // نفس لون الكروت لدمج الشريط العلوي
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF2C2C2C), // لون تعبئة الحقل في الليلي
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: kPrimaryColor),
          ),
          labelStyle: const TextStyle(color: Colors.white70),
          hintStyle: const TextStyle(color: Colors.white38),
        ),
      );
}