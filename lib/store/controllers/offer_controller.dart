import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../models/offer.dart';
import '../database/database_helper_merged.dart';

class OfferController extends GetxController {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final discountController = TextEditingController();
  final durationController = TextEditingController();

  final imagePath = RxnString();
  final isSubmitting = false.obs;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      imagePath.value = image.path;
    }
  }

  Future<void> submitOffer(GlobalKey<FormState> formKey) async {
    if (!(formKey.currentState?.validate() ?? false)) return;
    try {
      isSubmitting.value = true;
      final offer = Offer(
        title: titleController.text,
        description: descriptionController.text,
        discountPercent: double.tryParse(discountController.text) ?? 0.0,
        duration: int.tryParse(durationController.text) ?? 0,
        image: imagePath.value,
      );
      await DatabaseHelper().insertOffer(offer);
      Get.back();
      Get.snackbar('نجاح', 'تم إضافة العرض بنجاح', snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('خطأ', 'تعذر إضافة العرض');
    } finally {
      isSubmitting.value = false;
    }
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    discountController.dispose();
    durationController.dispose();
    super.onClose();
  }
}
