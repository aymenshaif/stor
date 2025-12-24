import 'package:aymen/view/screens/admin/manage_categories/admin_add_category_screen.dart';
import 'package:aymen/view/screens/admin/manage_orders/admin_orders_screen.dart';
import 'package:aymen/view/screens/admin/manage_products/admin_add_product_screen.dart';
import 'package:aymen/view/screens/admin/manage_products/admin_products_screen.dart';
import 'package:aymen/view/screens/items/items_screen.dart';
import 'package:aymen/view/screens/orders/orders_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/constants/app_routes.dart';
import 'core/middleware/my_middleware.dart';

// Auth
import 'view/screens/auth/login_screen.dart'; 
import 'view/screens/auth/register_screen.dart';

// Home
import 'view/screens/home/home_screen.dart'; 
import 'view/screens/home/home_controller.dart';

// Cart & Details
import 'view/screens/cart/cart_screen.dart';
import 'view/screens/product_details/product_details_screen.dart';

// Admin
import 'view/screens/admin/admin_dashboard.dart';
// استيراد شاشات الإدارة الجديدة
import 'view/screens/admin/manage_categories/admin_categories_screen.dart';
import 'view/screens/admin/manage_ads/admin_ads_screen.dart';

List<GetPage<dynamic>>? routes = [

  // --- Start ---
  GetPage(
    name: "/", 
    page: () => const LoginScreen(), 
    middlewares: [MyMiddleware()] 
  ),

  // --- Auth ---
  GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
  GetPage(name: AppRoutes.register, page: () => const RegisterScreen()),

  // --- User Home ---
  GetPage(
    name: AppRoutes.home, 
    page: () => const HomeScreen(), 
    binding: BindingsBuilder(() {
      Get.put(HomeControllerImp());
    }),
  ),

  // --- Product Details ---
  GetPage(
    name: AppRoutes.productDetails, 
    page: () => const ProductDetailsScreen()
  ),

  // --- Cart ---
  GetPage(
    name: AppRoutes.cart, 
    page: () => const CartScreen()
  ),

  // =========================================================
  // --- Admin Panel Routes ---
  // =========================================================
  
  // 1. لوحة القيادة
  GetPage(
    name: AppRoutes.adminHome, 
    page: () => const AdminDashboardScreen() 
  ),

  // 2. إدارة الأقسام (تم الربط بالشاشة الحقيقية)
  GetPage(
    name: AppRoutes.adminCategories, 
    page: () => const AdminCategoriesScreen()
  ),

  // 3. إدارة الإعلانات (تم الربط بالشاشة الحقيقية)
  GetPage(
    name: AppRoutes.adminAds, 
    page: () => const AdminAdsScreen()
  ),

  GetPage(name: "/orders", page: () => const OrdersScreen()),

  GetPage(name: "/items", page: () => const ItemsScreen()),

  GetPage(name: AppRoutes.adminAddCategory, page: () => const AdminAddCategoryScreen()),

 GetPage(
  name: AppRoutes.adminOrders, 
  page: () => const AdminOrdersScreen()
),

  GetPage(
  name: AppRoutes.adminProducts, 
  page: () => const AdminProductsScreen()
),

// 5. شاشة إضافة/تعديل منتج (جديدة)
GetPage(
  name: AppRoutes.adminAddProduct, 
  page: () => const AdminAddProductScreen()
),

  // 4. إدارة المنتجات (مؤقت - الخطوة القادمة)
  GetPage(
    name: AppRoutes.adminProducts, 
    page: () => const Scaffold(body: Center(child: Text("Products Manage (Coming Soon)")))
  ),

  // 5. إدارة الطلبات (مؤقت - الخطوة التي تليها)
  // GetPage(
  //   name: AppRoutes.adminOrders, 
  //   page: () => const Scaffold(body: Center(child: Text("Orders Manage (Coming Soon)")))
  // ),
];

// --- شاشات مؤقتة قديمة (يمكن حذفها إذا لم تعد مستخدمة في أي مكان آخر) ---
class UserHomeScreenPlaceholder extends StatelessWidget {
  const UserHomeScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("User Home")), body: const Center(child: Text("Welcome User")));
  }
}

class AdminHomeScreenPlaceholder extends StatelessWidget {
  const AdminHomeScreenPlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text("Admin Dashboard")), body: const Center(child: Text("Welcome Admin")));
  }
}