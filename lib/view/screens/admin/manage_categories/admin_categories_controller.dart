import 'dart:io'; // للتعامل مع الملفات
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart'; // مكتبة الصور
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/category_model.dart';

class AdminCategoriesController extends GetxController {
  SqlDb sqlDb = SqlDb();
  List<CategoryModel> categories = [];
  StatusRequest statusRequest = StatusRequest.none;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController nameAr = TextEditingController();
  TextEditingController nameEn = TextEditingController();
  
  // --- متغيرات الصور الجديدة ---
  File? file;
  String? currentImageUrl;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  // دالة جلب البيانات
  getData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await sqlDb.readData("SELECT * FROM categories");
    categories.clear();
    for (var item in response) {
      categories.add(CategoryModel.fromJson(item as Map<String, dynamic>));
    }
    statusRequest = StatusRequest.success;
    update();
  }

  // دالة اختيار الصورة
  chooseImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      file = File(image.path);
      update();
    }
  }

  // الإضافة
  addData() async {
    if (formKey.currentState!.validate()) {
      if (file == null) return Get.snackbar("تنبيه", "يرجى اختيار صورة للقسم");

      statusRequest = StatusRequest.loading;
      update();
      
      String imgPath = file!.path; // مسار الصورة الجديدة

      await sqlDb.insertData('''
        INSERT INTO categories (name_ar, name_en, image)
        VALUES ('${nameAr.text}', '${nameEn.text}', '$imgPath')
      ''');
      
      getData();
      Get.back();
      Get.snackbar("نجاح", "تم إضافة القسم");
    }
  }

  // التعديل
  editData(int id) async {
    if (formKey.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();

      // استخدام الصورة الجديدة إذا اختارها، أو القديمة إذا لم يغيرها
      String imgPath = file != null ? file!.path : currentImageUrl!;

      await sqlDb.updateData('''
        UPDATE categories 
        SET name_ar = '${nameAr.text}',
            name_en = '${nameEn.text}',
            image = '$imgPath'
        WHERE id = $id
      ''');

      getData();
      Get.back();
      Get.snackbar("نجاح", "تم تعديل القسم");
    }
  }

  deleteData(int id) async {
    await sqlDb.deleteData("DELETE FROM categories WHERE id = $id");
    getData();
  }

  goToAdd() {
    nameAr.clear();
    nameEn.clear();
    file = null;
    currentImageUrl = null;
    Get.toNamed(AppRoutes.adminAddCategory); 
  }

  goToEdit(CategoryModel category) {
    nameAr.text = category.nameAr!;
    nameEn.text = category.nameEn!;
    currentImageUrl = category.image;
    file = null;
    Get.toNamed(AppRoutes.adminAddCategory, arguments: {"category": category});
  }
}