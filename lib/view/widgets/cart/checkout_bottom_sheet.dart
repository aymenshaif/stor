import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../screens/cart/cart_controller.dart';
import '../auth/customtextformauth.dart'; 

class CheckoutBottomSheet extends GetView<CartController> {
  const CheckoutBottomSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: Get.height * 0.65, // زدنا الارتفاع قليلاً ليناسب الحقل الجديد
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Form(
        key: controller.formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // عنوان النافذة
              Row(
                children: [
                  const Icon(Icons.payment, color: AppColors.primary),
                  const SizedBox(width: 10),
                  Text(
                    "delivery_info".tr, 
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // 1. حقل الاسم (جديد)
              CustomTextFormAuth(
                hinttext: "الاسم الكامل",
                labeltext: "الاسم",
                iconData: Icons.person_outline,
                mycontroller: controller.nameController!, // ربطنا بالكونترولر
                valid: (val) {
                  if (val!.isEmpty) return "يرجى إدخال الاسم";
                  return null;
                },
                isNumber: false,
              ),

              // 2. حقل الهاتف
              CustomTextFormAuth(
                hinttext: "رقم للتواصل (يفضل واتساب)",
                labeltext: "phone".tr,
                iconData: Icons.phone_android_outlined,
                mycontroller: controller.phoneController!,
                valid: (val) {
                  if (val!.isEmpty) return "يرجى إدخال رقم الهاتف";
                  return null;
                },
                isNumber: true,
              ),

              // 3. حقل العنوان
              CustomTextFormAuth(
                hinttext: "ادخل عنوان التوصيل بالتفصيل",
                labeltext: "address".tr,
                iconData: Icons.location_on_outlined,
                mycontroller: controller.addressController!,
                valid: (val) {
                  if (val!.isEmpty) return "يرجى إدخال العنوان";
                  return null;
                },
                isNumber: false,
              ),

              const SizedBox(height: 10),
              
              // ملخص طريقة الدفع
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.backgroundLight,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3))
                ),
                child: Row(
                  children: [
                    Image.asset("assets/images/img_static/003-cash-on-delivery.png", width: 40),
                    const SizedBox(width: 10),
                    Text(
                      "cash_on_delivery".tr, 
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              
              const SizedBox(height: 20),

              // زر تأكيد الطلب
              SizedBox(
                width: double.infinity,
                child: MaterialButton(
                  onPressed: () {
                    controller.checkout();
                  },
                  color: AppColors.secondary,
                  textColor: Colors.black, 
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: Text(
                    "confirm_order".tr, 
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}