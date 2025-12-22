import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/home/product_card.dart'; // نعيد استخدام البطاقة
import 'items_controller.dart';

class ItemsScreen extends StatelessWidget {
  const ItemsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(ItemsController());

    return Scaffold(
      appBar: AppBar(
        title: GetBuilder<ItemsController>(
          builder: (controller) => Text(
            Get.locale?.languageCode == "ar" 
                ? controller.categoryModel.nameAr! 
                : controller.categoryModel.nameEn!
          )
        ),
        centerTitle: true,
      ),
      body: GetBuilder<ItemsController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
          ? const Center(child: CircularProgressIndicator())
          : controller.data.isEmpty
             ? Center(child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Icon(Icons.warning_amber, size: 80, color: AppColors.grey),
                   const Text("لا توجد منتجات في هذا القسم"),
                 ],
               ))
             : GridView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: controller.data.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, childAspectRatio: 0.7),
                  itemBuilder: (context, index) {
                    // نستخدم نفس البطاقة السابقة
                    return ProductCard(
                      productModel: controller.data[index],
                      onTap: () {
                         controller.goToProductDetails(controller.data[index]);
                      },
                      // ملاحظة: يمكنك هنا أيضاً ربط المفضلة كما فعلنا في الرئيسية
                    );
                  },
                ),
      ),
    );
  }
}