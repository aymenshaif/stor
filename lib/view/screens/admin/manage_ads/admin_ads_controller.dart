import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/class/status_request.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/ad_model.dart';

class AdminAdsController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;
  List<AdModel> ads = [];

  TextEditingController titleController = TextEditingController();
  TextEditingController bodyController = TextEditingController();
  
  // متغير لحفظ ملف الصورة المختار
  File? file;

  @override
  void onInit() {
    getData();
    super.onInit();
  }

  getData() async {
    statusRequest = StatusRequest.loading;
    update();
    List<Map> response = await sqlDb.readData("SELECT * FROM ads");
    ads.clear();
    for (var item in response) {
      ads.add(AdModel.fromJson(item as Map<String, dynamic>));
    }
    statusRequest = StatusRequest.success;
    update();
  }

  // دالة اختيار الصورة من المعرض
  chooseImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      file = File(image.path);
      update(); // تحديث الواجهة لعرض الصورة المختارة
    }
  }

  addData() async {
    if (titleController.text.isEmpty) {
       return Get.snackbar("تنبيه", "يرجى كتابة عنوان للإعلان");
    }
    if (file == null) {
       return Get.snackbar("تنبيه", "يرجى اختيار صورة للإعلان");
    }

    statusRequest = StatusRequest.loading;
    update();
    
    // حفظ مسار الصورة الموجودة في الجهاز
    String imgPath = file!.path;

    await sqlDb.insertData('''
      INSERT INTO ads (title, description, image)
      VALUES ('${titleController.text}', '${bodyController.text}', '$imgPath')
    ''');
    
    getData(); // تحديث القائمة
    Get.back(); // إغلاق صفحة الإضافة
    clearFields(); 
    Get.snackbar("نجاح", "تم نشر الإعلان بنجاح");
  }

  deleteData(int id) async {
    await sqlDb.deleteData("DELETE FROM ads WHERE id = $id");
    getData();
    Get.snackbar("تم", "تم حذف الإعلان");
  }

  clearFields() {
    titleController.clear();
    bodyController.clear();
    file = null; // تفريغ الصورة
    update();
  }
}