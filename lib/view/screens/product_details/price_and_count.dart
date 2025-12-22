import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../view/screens/product_details/details_controller.dart';

class PriceAndCount extends GetView<DetailsControllerImp> {
  final void Function()? onAdd;
  final void Function()? onRemove;
  final String price;
  final String count;

  const PriceAndCount(
      {Key? key,
      required this.onAdd,
      required this.onRemove,
      required this.price,
      required this.count})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // السعر
        Row(
          children: [
            Text("$price ",
                style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 30,
                    fontWeight: FontWeight.bold)),
            Text("currency".tr, style: const TextStyle(fontSize: 16)), // العملة
          ],
        ),
        const Spacer(),
        // عداد الكمية
        Row(
          children: [
            IconButton(onPressed: onAdd, icon: const Icon(Icons.add, size: 25)),
            Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.only(bottom: 2),
                width: 40,
                // height: 30,
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(5)), 
                child: Text(count,
                    style: const TextStyle(fontSize: 20, height: 1.1))),
            IconButton(
                onPressed: onRemove, icon: const Icon(Icons.remove, size: 25)),
          ],
        )
      ],
    );
  }
}