import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import 'orders_controller.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersController());

    return Scaffold(
      appBar: AppBar(title: Text("my_orders".tr), centerTitle: true),
      body: GetBuilder<OrdersController>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? const Center(child: CircularProgressIndicator())
            : controller.data.isEmpty
                ? Center(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history, size: 80, color: AppColors.grey),
                      const SizedBox(height: 10),
                      Text("no_orders".tr),
                    ],
                  ))
                : ListView.builder(
                    padding: const EdgeInsets.all(10),
                    itemCount: controller.data.length,
                    itemBuilder: (context, index) {
                      final order = controller.data[index];
                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "${'order_number'.tr} #${order.id}", 
                                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
                                  ),
                                  const Spacer(),
                                  Text(
                                    order.date!, 
                                    style: const TextStyle(color: AppColors.grey, fontSize: 12)
                                  ),
                                ],
                              ),
                              const Divider(),
                              Text("${'order_type'.tr}: ${'cash_on_delivery'.tr}"), 
                              Text("${'price'.tr}: ${order.totalPrice} ر.ي"),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Text("${'status'.tr}: ", style: const TextStyle(fontWeight: FontWeight.bold)),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: controller.printStatusColor(order.status!).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(color: controller.printStatusColor(order.status!))
                                    ),
                                    child: Text(
                                      controller.printStatus(order.status!),
                                      style: TextStyle(
                                        color: controller.printStatusColor(order.status!),
                                        fontWeight: FontWeight.bold
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}