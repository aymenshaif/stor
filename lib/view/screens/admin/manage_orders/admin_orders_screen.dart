import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/class/status_request.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../data/models/order_model.dart';
import 'admin_orders_controller.dart';

class AdminOrdersScreen extends StatelessWidget {
  const AdminOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminOrdersController());

    return Scaffold(
      appBar: AppBar(title: const Text("الطلبات الواردة"), centerTitle: true),
      body: GetBuilder<AdminOrdersController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.pendingOrders.isEmpty
                ? const Center(child: Text("لا توجد طلبات جديدة"))
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: controller.pendingOrders.length,
                    itemBuilder: (context, index) {
                      final order = controller.pendingOrders[index];
                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          // أيقونة تعبيرية
                          leading: CircleAvatar(
                            backgroundColor: AppColors.primary.withOpacity(0.1),
                            child: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary),
                          ),
                          
                          // معلومات مختصرة
                          title: Text("طلب رقم #${order.id}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("الإجمالي: ${order.totalPrice} ر.ي\nالتاريخ: ${order.date}"),
                          isThreeLine: true,

                          // زر التفاصيل
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: Colors.black,
                            ),
                            onPressed: () {
                              showOrderDetails(context, order, controller);
                            },
                            child: const Text("معاينة"),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }

  // نافذة عرض التفاصيل واتخاذ القرار
  void showOrderDetails(BuildContext context, OrderModel order, AdminOrdersController controller) {
    Get.defaultDialog(
      title: "تفاصيل الطلب #${order.id}",
      titleStyle: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
      content: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // مهم جداً داخل الـ Dialog
          children: [
            _buildInfoRow(Icons.person, "معرف العميل", "${order.userId}"),
            const Divider(),
            _buildInfoRow(Icons.phone, "رقم الهاتف", "${order.phone}"),
            const Divider(),
            _buildInfoRow(Icons.location_on, "العنوان", "${order.address}"),
            const Divider(),
            const Text("المنتجات المطلوبة:", style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
            const SizedBox(height: 5),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(5)
              ),
              // هنا نعرض النص الذي خزنناه في الـ Checkout (تفاصيل المنتجات)
              child: Text("${order.details}", style: const TextStyle(height: 1.5)),
            ),
            const SizedBox(height: 15),
            Center(
              child: Text(
                "الإجمالي: ${order.totalPrice} ر.ي", 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.secondary)
              )
            ),
          ],
        ),
      ),
      // الأزرار (قبول / رفض)
      confirm: MaterialButton(
        color: Colors.green,
        textColor: Colors.white,
        onPressed: () {
          controller.approveOrder(order.id!);
        },
        child: const Text("قبول وتجهيز"), 
      ),
      cancel: MaterialButton(
        color: Colors.red,
        textColor: Colors.white,
        onPressed: () {
          Get.back(); // إغلاق أولاً للتأكيد
          Get.defaultDialog(
             title: "تأكيد الرفض",
             middleText: "هل أنت متأكد من رفض وحذف هذا الطلب؟",
             textConfirm: "نعم أحذفه",
             confirmTextColor: Colors.white,
             onConfirm: (){
               Get.back(); // إغلاق تأكيد الحذف
               controller.deleteOrder(order.id!);
             },
             textCancel: "تراجع"
          );
        },
        child: const Text("رفض"), 
      ),
    );
  }

  // ودجت صغيرة لتنسيق النصوص داخل النافذة
  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey),
        const SizedBox(width: 10),
        Text("$title: ", style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(child: Text(value, style: const TextStyle(color: Colors.black87))),
      ],
    );
  }
}