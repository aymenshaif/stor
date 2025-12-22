import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_colors.dart';
import 'admin_products_controller.dart';

class AdminProductsScreen extends StatelessWidget {
  const AdminProductsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminProductsController());

    return Scaffold(
      appBar: AppBar(title: Text("manage_products".tr), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          Get.find<AdminProductsController>().goToAdd();
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: GetBuilder<AdminProductsController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.products.isEmpty
                ? const Center(child: Text("لا توجد منتجات"))
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: controller.products.length,
                    itemBuilder: (context, index) {
                      final prod = controller.products[index];
                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          // صورة المنتج
                          leading: Container(
                            width: 60,
                            height: 60,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.grey[100], 
                              borderRadius: BorderRadius.circular(5)
                            ),
                            child: Image.asset(prod.image!, fit: BoxFit.contain, errorBuilder: (c,o,s)=>const Icon(Icons.error)),
                          ),
                          
                          // الاسم والسعر
                          title: Text(Get.locale?.languageCode == 'ar' ? prod.nameAr! : prod.nameEn!, 
                                      style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${prod.price} ${'currency'.tr}", 
                                   style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                              if(prod.isFeatured == 1) 
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(4)),
                                  child: const Text("مميز", style: TextStyle(fontSize: 10, color: Colors.black)),
                                )
                            ],
                          ),
                          
                          // أزرار التحكم
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => controller.goToEdit(prod),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  Get.defaultDialog(
                                    title: "حذف",
                                    middleText: "هل أنت متأكد من حذف هذا المنتج؟",
                                    textConfirm: "نعم",
                                    textCancel: "لا",
                                    confirmTextColor: Colors.white,
                                    onConfirm: () {
                                      controller.deleteData(prod.id!);
                                      Get.back();
                                    }
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}