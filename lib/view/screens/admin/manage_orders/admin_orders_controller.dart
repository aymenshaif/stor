import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart'; // مكتبة فتح الروابط
import '../../../../core/class/status_request.dart';
import '../../../../data/database/sqldb.dart';
import '../../../../data/models/order_model.dart';

class AdminOrdersController extends GetxController {
  SqlDb sqlDb = SqlDb();
  StatusRequest statusRequest = StatusRequest.none;
  
  // قوائم الطلبات الثلاثة
  List<OrderModel> pendingOrders = [];   // Status 0
  List<OrderModel> acceptedOrders = [];  // Status 1
  List<OrderModel> archivedOrders = [];  // Status 2

  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  // 1. جلب وتصنيف الطلبات
  getOrders() async {
    statusRequest = StatusRequest.loading;
    update();

    // نجلب كل الطلبات
    List<Map> response = await sqlDb.readData("SELECT * FROM orders ORDER BY id DESC");
    
    // تصفير القوائم
    pendingOrders.clear();
    acceptedOrders.clear();
    archivedOrders.clear();

    for (var item in response) {
      OrderModel order = OrderModel.fromJson(item as Map<String, dynamic>);
      if (order.status == 0) {
        pendingOrders.add(order);
      } else if (order.status == 1) {
        acceptedOrders.add(order);
      } else {
        archivedOrders.add(order);
      }
    }

    statusRequest = StatusRequest.success;
    update();
  }

  // 2. ترقية حالة الطلب (الخطوة التالية)
  // 0 -> 1 (قبول)
  // 1 -> 2 (تم التسليم)
  nextStep(int orderId, int currentStatus) async {
    statusRequest = StatusRequest.loading;
    update();
    
    int nextStatus = currentStatus + 1;
    await sqlDb.updateData("UPDATE orders SET status = $nextStatus WHERE id = $orderId");
    
    getOrders(); // تحديث الواجهة
    
    String msg = nextStatus == 1 ? "تم قبول الطلب وجاري تحضيره" : "تم تسليم الطلب ونقله للأرشيف";
    Get.snackbar("نجاح", msg);
  }

  // 3. فتح الواتساب
  openWhatsApp(String phone) async {
    // تنسيق الرقم (إزالة الصفر في البداية وإضافة كود الدولة - مثال لليمن 967)
    // يمكنك تعديل المنطق حسب دولتك
    String formattedPhone = phone; 
    if(phone.startsWith("0")){
      formattedPhone = phone.substring(1);
    }
    // رابط الواتساب العالمي
    var androidUrl = "whatsapp://send?phone=+967$formattedPhone&text=مرحباً، بخصوص طلبك من متجر الإدريسي";
    
    try {
      await launchUrl(Uri.parse(androidUrl));
    } catch (e) {
      Get.snackbar("تنبيه", "تطبيق واتساب غير مثبت أو الرقم غير صحيح");
    }
  }

  // 4. حذف الطلب نهائياً
  deleteOrder(int orderId) async {
    await sqlDb.deleteData("DELETE FROM orders WHERE id = $orderId");
    getOrders();
    Get.back();
  }
}