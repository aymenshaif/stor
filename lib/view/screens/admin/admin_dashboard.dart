// Admin dashboard
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/admin/admin_card.dart';
import 'admin_home_controller.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminHomeController());
    
    return Scaffold(
      appBar: AppBar(
        title: Text("admin_panel".tr), // "لوحة المشرف"
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
               Get.find<AdminHomeController>().logout();
            }, 
            icon: const Icon(Icons.logout)
          )
        ],
      ),
      body: GetBuilder<AdminHomeController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
        ? const Center(child: CircularProgressIndicator())
        : Container(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              // ترحيب
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Column(
                  children: [
                    const Text(
                      "أهلاً بك أيها المشرف",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "لديك ${controller.ordersCount} طلبات جديدة بحاجة للمراجعة",
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              
              // الشبكة
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.1,
                  children: [
                    AdminCard(
                      title: "view_orders", // الطلبات
                      count: "${controller.ordersCount}",
                      icon: Icons.shopping_cart_checkout,
                      onTap: () {
                        controller.goToOrders();
                      },
                    ),
                    AdminCard(
                      title: "manage_products", // المنتجات
                      count: "${controller.productsCount}",
                      icon: Icons.inventory_2_outlined,
                      onTap: () {
                        controller.goToProducts();
                      },
                    ),
                    AdminCard(
                      title: "manage_categories", // الأقسام
                      count: "${controller.categoriesCount}",
                      icon: Icons.category_outlined,
                      onTap: () {
                        controller.goToCategories();
                      },
                    ),
                    AdminCard(
                      title: "manage_ads", // الإعلانات
                      count: "إدارة", // أو يمكن وضع رقم
                      icon: Icons.campaign_outlined,
                      onTap: () {
                        controller.goToAds();
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}