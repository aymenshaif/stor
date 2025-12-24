import 'package:aymen/view/widgets/cart/checkout_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/cart/custom_cart_list.dart';
import 'cart_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // الكنترولر محقون مسبقاً في HomeScreen، لكن لا ضرر من التأكيد عليه
    Get.put(CartController());
    
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text("cart".tr, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      
      body: GetBuilder<CartController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.data.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.withOpacity(0.1),
                            shape: BoxShape.circle
                          ),
                          child: Icon(Icons.shopping_bag_outlined, size: 80, color: AppColors.primary.withOpacity(0.5)),
                        ),
                        const SizedBox(height: 20),
                        Text("السلة فارغة", style: TextStyle(fontSize: 18, color: AppColors.grey, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                : Stack(
                    children: [
                      // القائمة
                      ListView.separated(
                        // زدنا البادينج السفلي لكي لا يختفي آخر عنصر خلف الزر
                        padding: const EdgeInsets.only(top: 10, left: 15, right: 15, bottom: 160), 
                        itemCount: controller.data.length,
                        separatorBuilder: (ctx, index) => const SizedBox(height: 10),
                        itemBuilder: (context, index) => CustomCartList(
                          cartModel: controller.data[index],
                          onDelete: () async {
                            await controller.delete(controller.data[index].id!);
                          },
                        ),
                      ),
                      
                      // زر إتمام الطلب العائم (تم تعديل الموقع)
                      Positioned(
                        bottom: 90, // <--- التعديل الجوهري: رفعنا الزر فوق الناف بار
                        left: 20,
                        right: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 5),
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text("الإجمالي", style: TextStyle(fontSize: 12, color: Colors.grey)),
                                  Text(
                                    "${controller.priceOrders}", 
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)
                                  ),
                                ],
                              ),
                              const Spacer(),
                              ElevatedButton(
                                onPressed: () {
                                  Get.bottomSheet(
                                    const CheckoutBottomSheet(),
                                    enterBottomSheetDuration: const Duration(milliseconds: 400),
                                    isScrollControlled: true,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                                  elevation: 0
                                ),
                                child: const Text("شراء", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
      ),
    );
  }
}