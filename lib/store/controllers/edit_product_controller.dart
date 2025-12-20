import 'dart:io';

import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../database/database_helper_merged.dart';
import '../models/product.dart';
import '../models/category.dart';

class EditProductController extends GetxController {
  final Product product;

  EditProductController(this.product);

  final titleController = TextEditingController();
  final subTitleController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  final categories = <Category>[].obs;
  final selectedCategory = Rxn<Category>();
  final isLoadingCategories = true.obs;
  final isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    titleController.text = product.title;
    subTitleController.text = product.subTitle;
    priceController.text = product.price.toString();
    descriptionController.text = product.description;
    imageController.text = product.image;
    loadCategories();
  }

  Future<void> loadCategories() async {
    isLoadingCategories.value = true;
    try {
      final db = DatabaseHelper();
      final list = await db.getCategories();
      categories.assignAll(list);
      if (product.categoryId != null) {
        selectedCategory.value = list.firstWhere(
          (c) => c.id == product.categoryId,
          orElse: () => list.isNotEmpty ? list.first : Category(name: 'الإلكترونيات'),
        );
      } else if (list.isNotEmpty) {
        selectedCategory.value = list.first;
      }
    } catch (e) {
      // ignore
    } finally {
      isLoadingCategories.value = false;
    }
  }

  Future<bool> updateProduct() async {
    if (titleController.text.trim().isEmpty || priceController.text.trim().isEmpty) return false;
    isSubmitting.value = true;
    try {
      final updated = Product(
        id: product.id,
        title: titleController.text.trim(),
        subTitle: subTitleController.text.trim(),
        price: double.tryParse(priceController.text.trim()) ?? 0.0,
        description: descriptionController.text.trim(),
        image: imageController.text.trim(),
        categoryId: selectedCategory.value?.id,
      );
      final db = DatabaseHelper();
      await db.updateProduct(updated);
      return true;
    } catch (e) {
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    subTitleController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    super.onClose();
  }
}
