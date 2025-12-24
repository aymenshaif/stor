import 'package:curved_navigation_bar/curved_navigation_bar.dart'; 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../cart/cart_controller.dart'; 
import '../favorites/favorite_controller.dart'; // هام جداً
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    Get.put(CartController());
    Get.put(FavoriteController()); // حقن كونترولر المفضلة ليعمل في الخلفية
    
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        extendBody: true, 
        body: IndexedStack(
           index: controller.currentPage, 
           children: controller.listPage,
        ),
        
        bottomNavigationBar: CurvedNavigationBar(
          index: controller.currentPage,
          height: 60.0, 
          items: <Widget>[
            const Icon(Icons.home_outlined, size: 30, color: Colors.white),
            
            // --- أيقونة المفضلة (يمكن إضافة عداد هنا أيضاً مستقبلاً) ---
            const Icon(Icons.favorite_border, size: 30, color: Colors.white),
            
            // --- أيقونة السلة مع العداد ---
            GetBuilder<CartController>(
              builder: (cartController) => Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(Icons.shopping_cart_outlined, size: 30, color: Colors.white),
                  if (cartController.totalItemsCount > 0)
                    Positioned(
                      top: -8,
                      right: -8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5)
                        ),
                        child: Text(
                          "${cartController.totalItemsCount}",
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                      ),
                    )
                ],
              ),
            ),
            
            const Icon(Icons.settings_outlined, size: 30, color: Colors.white),
          ],
          color: AppColors.primary,
          buttonBackgroundColor: AppColors.secondary,
          backgroundColor: Colors.transparent,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 300),
          onTap: (index) {
            controller.changePage(index);
          },
        ),
      ),
    );
  }
}