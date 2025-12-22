import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/services/settings_service.dart';
import '../../../data/database/sqldb.dart';
import '../../../data/models/order_model.dart';

class OrdersController extends GetxController {
  SqlDb sqlDb = SqlDb();
  SettingsService myServices = Get.find();
  
  List<OrderModel> data = [];
  StatusRequest statusRequest = StatusRequest.none;

  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  getOrders() async {
    statusRequest = StatusRequest.loading;
    update();

    String userId = myServices.sharedPrefs.getString("id")!;
    
    // جلب طلبات المستخدم الحالي فقط، مرتبة من الأحدث
    List<Map> response = await sqlDb.readData(
      "SELECT * FROM orders WHERE user_id = $userId ORDER BY id DESC"
    );

    data.clear();
    for (var item in response) {
      data.add(OrderModel.fromJson(item as Map<String, dynamic>));
    }

    statusRequest = StatusRequest.success;
    update();
  }

  // دالة مساعدة لتحويل رقم الحالة إلى نص
  String printStatus(int val) {
    if (val == 0) return "pending_approval".tr; // بانتظار الموافقة
    if (val == 1) return "preparing".tr;        // قيد التحضير
    return "delivered".tr;                      // تم التسليم
  }

  // دالة مساعدة للون الحالة
  Color printStatusColor(int val) {
    if (val == 0) return Colors.blue; 
    if (val == 1) return Colors.orange; 
    return Colors.green; 
  }
}