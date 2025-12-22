import 'package:curved_navigation_bar/curved_navigation_bar.dart'; 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن الكونترولر
    Get.put(HomeControllerImp());
    
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        // هذه الخاصية مهمة جداً لجعل الخلفية تظهر خلف الشريط المنحني
        extendBody: true, 
        
        // استخدام IndexedStack يحافظ على حالة الصفحات عند التنقل (مثل مكان السكرول)
        body: IndexedStack(
           index: controller.currentPage, // <--- الاسم الصحيح للمتغير
           children: controller.listPage,
        ),
        
        // --- الشريط السفلي المنحني ---
        bottomNavigationBar: CurvedNavigationBar(
          index: controller.currentPage, // <--- الاسم الصحيح للمتغير
          height: 60.0, 
          items: const <Widget>[
            Icon(Icons.home_outlined, size: 30, color: Colors.white),
            Icon(Icons.favorite_border, size: 30, color: Colors.white),
            Icon(Icons.shopping_cart_outlined, size: 30, color: Colors.white),
            Icon(Icons.settings_outlined, size: 30, color: Colors.white),
          ],
          color: AppColors.primary, // لون الشريط (الأزرق الملكي)
          buttonBackgroundColor: AppColors.secondary, // لون الدائرة العائمة (الأصفر الذهبي)
          backgroundColor: Colors.transparent, // خلفية شفافة ليعمل الانحناء بشكل صحيح
          animationCurve: Curves.easeInOut, // نوع الحركة
          animationDuration: const Duration(milliseconds: 400), // سرعة الحركة
          onTap: (index) {
            controller.changePage(index);
          },
          letIndexChange: (index) => true,
        ),
      ),
    );
  }
}