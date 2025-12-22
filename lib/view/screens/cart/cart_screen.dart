import 'package:aymen/view/widgets/cart/checkout_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/cart/bottom_navgation_bar_cart.dart';
import '../../widgets/cart/custom_cart_list.dart';
import 'cart_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(CartController());
    
    return Scaffold(
      appBar: AppBar(
        title: Text("cart".tr, style: const TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      // الشريط السفلي يظهر فقط إذا كان هناك عناصر
      bottomNavigationBar: GetBuilder<CartController>(
        builder: (controller) => controller.data.isEmpty 
          ? const SizedBox() 
          : BottomNavgationBarCart(
              price: "${controller.priceOrders}",
              onCheckout: () {
              Get.bottomSheet(
                  const CheckoutBottomSheet(),
                  enterBottomSheetDuration: const Duration(milliseconds: 400),
                  isScrollControlled: true, // للسماح بالحقول بأخذ مساحتها عند فتح الكيبورد
                );
              },
            ),
      ),
      body: GetBuilder<CartController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.data.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.remove_shopping_cart_outlined, size: 100, color: AppColors.grey),
                        const SizedBox(height: 20),
                        Text("السلة فارغة", style: TextStyle(fontSize: 20, color: AppColors.grey)),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(15),
                    children: [
                      ...List.generate(
                        controller.data.length,
                        (index) => CustomCartList(
                          cartModel: controller.data[index],
                          onDelete: () async {
                            await controller.delete(controller.data[index].id!);
                          },
                        ),
                      )
                    ],
                  ),
      ),
    );
  }
}