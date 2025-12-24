// App colors constants
import 'package:flutter/material.dart';

class AppColors {
  // --- الألوان الأساسية (Brand Colors) ---
  // الأزرق الملكي: اللون الرئيسي للهوية البصرية
  static const Color primary = Color(0xFF4169E1); 
  
  // لون التفاعل (للازرار الثانوية، التنبيهات، أو تمييز العروض) - أصفر ذهبي يتناسب مع الأزرق
  static const Color secondary = Color(0xFFFBC02D); 

  // --- ألوان الخلفيات (Backgrounds) ---
  // وضع النهار
  static const Color backgroundLight = Color(0xFFF8F9FA); // أبيض مائل للرمادي الخفيف جداً (مريح للعين أكثر من الأبيض الناصع)
  static const Color surfaceLight = Colors.white; // للكروت والقوائم

  // وضع الليل
  static const Color backgroundDark = Color(0xFF121212); // أسود ليلي (Standard Dark Mode)
  static const Color surfaceDark = Color(0xFF1E1E1E); // رمادي غامق جداً للكروت

  // --- ألوان النصوص (Texts) ---
  static const Color textPrimaryLight = Color(0xFF212121); // أسود فحمي
  static const Color textSecondaryLight = Color(0xFF757575); // رمادي للنصوص الفرعية

  static const Color textPrimaryDark = Color(0xFFE0E0E0); // أبيض مائل للرمادي
  static const Color textSecondaryDark = Color(0xFFB0B0B0); // رمادي فاتح

  // --- ألوان الحالة (Status Colors) ---
  static const Color success = Color(0xFF4CAF50); // أخضر للنجاح
  static const Color error = Color(0xFFD32F2F);   // أحمر للخطأ
  static const Color warning = Color(0xFFFFA000); // برتقالي للتحذير
  
  // --- ألوان إضافية ---
  static const Color grey = Color(0xFF9E9E9E);
  static const Color lightGrey = Color(0xFFEEEEEE);
}