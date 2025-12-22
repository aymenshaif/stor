import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/category_model.dart';

class AdminCategoriesController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;
  
  List<CategoryModel> categories = [];

  // متحكمات النصوص للإضافة والتعديل
  TextEditingController nameArController = TextEditingController();
  TextEditingController nameEnController = TextEditingController();
  TextEditingController imageController = TextEditingController();

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  // جلب البيانات
  getData() async {
    statusRequest = StatusRequest.loading;
    update();
    
    List<Map> response = await sqlDb.readData("SELECT * FROM categories");
    categories.clear();
    for (var item in response) {
      categories.add(CategoryModel.fromJson(item as Map<String, dynamic>));
    }

    statusRequest = StatusRequest.success;
    update();
  }

  // إضافة قسم جديد
  addData() async {
    if (nameArController.text.isNotEmpty && nameEnController.text.isNotEmpty) {
      statusRequest = StatusRequest.loading;
      update();

      // نستخدم صورة افتراضية إذا لم يحدد المشرف صورة
      String img = imageController.text.isEmpty ? "assets/images/img_static/logo.png" : imageController.text;

      await sqlDb.insertData('''
        INSERT INTO categories (name_ar, name_en, image)
        VALUES ('${nameArController.text}', '${nameEnController.text}', '$img')
      ''');

      getData(); // تحديث القائمة
      Get.back(); // إغلاق النافذة
      clearFields();
      Get.snackbar("نجاح", "تم إضافة القسم بنجاح");
    }
  }

  // تعديل قسم
  editData(int id) async {
    statusRequest = StatusRequest.loading;
    update();

    String img = imageController.text; // نفترض أنه أدخل رابط جديد أو ترك القديم

    await sqlDb.updateData('''
      UPDATE categories 
      SET name_ar = '${nameArController.text}', 
          name_en = '${nameEnController.text}',
          image = '$img'
      WHERE id = $id
    ''');

    getData();
    Get.back();
    clearFields();
    Get.snackbar("نجاح", "تم تعديل القسم بنجاح");
  }

  // حذف قسم
  deleteData(int id) async {
    await sqlDb.deleteData("DELETE FROM categories WHERE id = $id");
    getData();
    Get.snackbar("تنبيه", "تم حذف القسم بنجاح");
  }

  // ملء الحقول عند التعديل
  fillFields(CategoryModel model) {
    nameArController.text = model.nameAr!;
    nameEnController.text = model.nameEn!;
    imageController.text = model.image!;
  }

  clearFields() {
    nameArController.clear();
    nameEnController.clear();
    imageController.clear();
  }
}