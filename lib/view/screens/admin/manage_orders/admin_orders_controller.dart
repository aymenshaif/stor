import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/order_model.dart';

class AdminOrdersController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;
  
  // قائمة الطلبات المعلقة
  List<OrderModel> pendingOrders = [];

  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  // 1. جلب الطلبات (فقط التي حالتها pending)
  getOrders() async {
    statusRequest = StatusRequest.loading;
    update();

    // نجلب الطلبات مرتبة من الأحدث للأقدم
    List<Map> response = await sqlDb.readData("SELECT * FROM orders WHERE status = 'pending' ORDER BY id DESC");
    
    pendingOrders.clear();
    for (var item in response) {
      // هنا نستخدم التصحيح الذي تعلمناه (as Map<String, dynamic>)
      pendingOrders.add(OrderModel.fromJson(item as Map<String, dynamic>));
    }

    statusRequest = StatusRequest.success;
    update();
  }

  // 2. الموافقة على الطلب (تحويله إلى accepted)
  approveOrder(int orderId) async {
    statusRequest = StatusRequest.loading;
    update();

    await sqlDb.updateData("UPDATE orders SET status = 'accepted' WHERE id = $orderId");
    
    // تحديث القائمة (سيختفي الطلب المقبول من القائمة لأنه لم يعد pending)
    getOrders(); 
    Get.back(); // إغلاق النافذة
    Get.snackbar("نجاح", "تم قبول الطلب بنجاح");
  }

  // 3. رفض/حذف الطلب
  deleteOrder(int orderId) async {
    await sqlDb.deleteData("DELETE FROM orders WHERE id = $orderId");
    getOrders();
    Get.back();
    Get.snackbar("تنبيه", "تم حذف الطلب");
  }
}