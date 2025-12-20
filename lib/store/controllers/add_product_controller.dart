import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

import '../database/database_helper_merged.dart';
import '../models/category.dart';
import '../models/product.dart';

class AddProductController extends GetxController {
  final titleController = TextEditingController();
  final subTitleController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  final imagePath = RxnString();
  final isLoadingCategories = true.obs;
  final categories = <Category>[].obs;
  final selectedCategory = Rxn<Category>();
  final isSubmitting = false.obs;

  final ImagePicker _picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  Future<void> loadCategories() async {
    try {
      final dbHelper = DatabaseHelper();
      final list = await dbHelper.getCategories();
      categories.assignAll(list);
      if (list.isNotEmpty) selectedCategory.value = list.first;
    } catch (e) {
      // ignore errors; UI can show empty list
    } finally {
      isLoadingCategories.value = false;
    }
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final picked = await _picker.pickImage(source: source);
      if (picked != null) imagePath.value = picked.path;
    } catch (e) {
      // ignore
    }
  }

  Future<bool> submit() async {
    if (titleController.text.trim().isEmpty || priceController.text.trim().isEmpty || imagePath.value == null) {
      return false;
    }
    isSubmitting.value = true;
    try {
      final product = Product(
        price: double.tryParse(priceController.text.trim()) ?? 0.0,
        title: titleController.text.trim(),
        subTitle: subTitleController.text.trim(),
        description: descriptionController.text.trim(),
        image: imagePath.value!,
        categoryId: selectedCategory.value?.id,
      );
      final dbHelper = DatabaseHelper();
      await dbHelper.insertProduct(product);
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
    super.onClose();
  }
}
