import 'package:aymen/core/class/status_request.dart';
import 'package:aymen/core/constants/app_colors.dart';
import 'package:aymen/data/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'admin_orders_controller.dart';

class AdminOrdersScreen extends StatelessWidget {
  const AdminOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AdminOrdersController());

    return DefaultTabController(
      length: 3, // عدد التبويبات
      child: Scaffold(
        appBar: AppBar(
          title: const Text("إدارة الطلبات"),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: AppColors.secondary, // أصفر ذهبي
            tabs: [
              Tab(text: "جديدة", icon: Icon(Icons.new_releases_outlined)),
              Tab(text: "قيد التنفيذ", icon: Icon(Icons.work_history_outlined)),
              Tab(text: "أرشيف", icon: Icon(Icons.archive_outlined)),
            ],
          ),
        ),
        body: GetBuilder<AdminOrdersController>(
          builder: (controller) => controller.statusRequest == StatusRequest.loading
              ? const Center(child: CircularProgressIndicator())
              : TabBarView(
                  children: [
                    // التبويب 1: طلبات جديدة
                    _buildOrderList(controller.pendingOrders, controller, 0),
                    // التبويب 2: قيد التنفيذ
                    _buildOrderList(controller.acceptedOrders, controller, 1),
                    // التبويب 3: الأرشيف
                    _buildOrderList(controller.archivedOrders, controller, 2),
                  ],
                ),
        ),
      ),
    );
  }

  // دالة مساعدة لبناء القائمة (لتقليل التكرار)
  Widget _buildOrderList(List<OrderModel> orders, AdminOrdersController controller, int status) {
    if (orders.isEmpty) {
      return const Center(child: Text("لا توجد طلبات في هذه القائمة"));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.person, color: AppColors.primary, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      "${order.customerName}", // عرض اسم العميل
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const Spacer(),
                    Text("#${order.id}", style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const Divider(),
                Text("الإجمالي: ${order.totalPrice} ر.ي"),
                Text("العنوان: ${order.address}"),
                Text("التاريخ: ${order.date}"),
                const SizedBox(height: 10),
                
                // أزرار التحكم
                Row(
                  children: [
                    // زر الواتساب
                    IconButton(
                      onPressed: () => controller.openWhatsApp(order.phone!),
                      icon: const Icon(Icons.whatshot, color: Colors.green, size: 30), // أيقونة شبيهة بالواتساب
                      tooltip: "مراسلة العميل",
                    ),
                    
                    const Spacer(),
                    
                    // زر التفاصيل
                    OutlinedButton(
                      onPressed: () => showOrderDetails(context, order, controller),
                      child: const Text("التفاصيل"),
                    ),
                    
                    const SizedBox(width: 10),
                    
                    // زر الإجراء الرئيسي (يعتمد على الحالة)
                    if (status != 2) // إذا لم يكن في الأرشيف
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: status == 0 ? Colors.blue : Colors.green, // أزرق للقبول، أخضر للتسليم
                        ),
                        onPressed: () {
                          controller.nextStep(order.id!, status);
                        },
                        child: Text(
                          status == 0 ? "قبول الطلب" : "تم التسليم",
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  // نافذة التفاصيل (لم تتغير كثيراً، فقط تحسينات بسيطة)
  void showOrderDetails(BuildContext context, OrderModel order, AdminOrdersController controller) {
    Get.defaultDialog(
      title: "تفاصيل الطلب",
      content: Column(
        children: [
          ListTile(
            title: Text(order.details!),
            subtitle: const Text("المنتجات المطلوبة"),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: Text(order.phone!),
            onTap: () => controller.openWhatsApp(order.phone!),
            textColor: Colors.blue,
          ),
        ],
      ),
      textCancel: "إغلاق",
      confirmTextColor: Colors.white,
      onConfirm: (){
        Get.back();
      }
    );
  }
}