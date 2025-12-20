import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import '../constanes/constans.dart';
import '../models/product.dart';
import 'edit_product_screen.dart';
import '../controllers/select_product_controller.dart';

class SelectProductScreen extends StatelessWidget {
  SelectProductScreen({super.key});

  final SelectProductController _ctrl = Get.put(SelectProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اختر منتج للتعديل'),
        backgroundColor: kPrimaryColor,
      ),
      body: Obx(() {
        if (_ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (_ctrl.products.isEmpty) {
          return const Center(child: Text('لا توجد منتجات متاحة', style: TextStyle(fontSize: 18)));
        }
        return ListView.builder(
          itemCount: _ctrl.products.length,
          itemBuilder: (context, index) {
            final product = _ctrl.products[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: product.image.startsWith('assets/')
                          ? Image.asset(product.image, fit: BoxFit.cover)
                          : Image.file(File(product.image), fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            product.subTitle,
                            style: TextStyle(
                              fontSize: 14,
                              color: kTextLightColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${product.price} ريال',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: kSecondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.edit, color: kBlueColor),
                      onPressed: () {
                        Get.to(() => EditProductScreen(product: product));
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
