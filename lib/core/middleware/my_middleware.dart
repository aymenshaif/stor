import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_routes.dart';
import '../services/settings_service.dart';

class MyMiddleware extends GetMiddleware {
  
  // الأولوية: كلما كان الرقم أقل، كلما تنفذ الميدل وير أولاً
  @override
  int? get priority => 1;

  // الوصول للخدمات لقراءة الذاكرة
  SettingsService myServices = Get.find();

  @override
  RouteSettings? redirect(String? route) {
    
    // 1. التحقق هل المستخدم مسجل دخول بالفعل؟
    if (myServices.sharedPrefs.getBool("isLogin") == true) {
      
      // قراءة الصلاحية (Role)
      String? role = myServices.sharedPrefs.getString("role");

      if (role == "admin") {
        // توجيه المشرف للوحة التحكم
        return const RouteSettings(name: AppRoutes.adminHome);
      } else {
        // توجيه المستخدم العادي للمتجر
        return const RouteSettings(name: AppRoutes.home);
      }
    }

    // 2. هل المستخدم رأى شاشة اختيار اللغة سابقاً؟ (Onboarding)
    // سنعتمد هذا المنطق: إذا كان قد اختار اللغة سابقاً، نرسله لصفحة الدخول مباشرة
    // إذا لم يخترها، نتركه يذهب للمسار الافتراضي (اختيار اللغة)
    if (myServices.sharedPrefs.getString("lang") != null) {
       // يمكننا توجيهه لصفحة الدخول مباشرة إذا أردت تجاوز اختيار اللغة كل مرة
       return const RouteSettings(name: AppRoutes.login);
    }

    // إذا لم تنطبق أي شروط أعلاه، لا تقم بأي توجيه (null)
    // بمعنى: اسمح للتطبيق بفتح الشاشة الافتراضية المحددة في main.dart
    return null;
  }
}