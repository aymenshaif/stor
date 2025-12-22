import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart'; // تأكد من استيراد المسارات
import '../../widgets/home/custombottomappbarhome.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp()); 
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        
        // --- هنا ربط زر السلة ---
        floatingActionButton: FloatingActionButton(
          backgroundColor: AppColors.primary,
          onPressed: () {
             // الانتقال المباشر لشاشة السلة
             Get.toNamed(AppRoutes.cart); 
          },
          child: const Icon(Icons.shopping_basket_outlined, color: Colors.white),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        // -----------------------
        
        bottomNavigationBar: const CustomBottomAppBarHome(),
        
        body: controller.listPage.elementAt(controller.currentBodyIndex),
      ),
    );
  }
}