import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/ad_model.dart';

class AdminAdsController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;
  List<AdModel> ads = [];

  TextEditingController titleController = TextEditingController();
  TextEditingController bodyController = TextEditingController();
  TextEditingController imageController = TextEditingController();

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

  addData() async {
    if (titleController.text.isNotEmpty) {
      statusRequest = StatusRequest.loading;
      update();
      String img = imageController.text.isEmpty ? "assets/images/img_static/002-sale-tag.png" : imageController.text;
      
      await sqlDb.insertData('''
        INSERT INTO ads (title, description, image)
        VALUES ('${titleController.text}', '${bodyController.text}', '$img')
      ''');
      getData();
      Get.back();
      clearFields();
      Get.snackbar("نجاح", "تم نشر الإعلان");
    }
  }

  deleteData(int id) async {
    await sqlDb.deleteData("DELETE FROM ads WHERE id = $id");
    getData();
    Get.snackbar("تم", "تم حذف الإعلان");
  }

  clearFields() {
    titleController.clear();
    bodyController.clear();
    imageController.clear();
  }
}