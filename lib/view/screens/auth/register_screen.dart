// Register screen
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
import '../../../view/widgets/auth/custombuttonauth.dart';
import '../../../view/widgets/auth/customtextformauth.dart';
import 'auth_controller.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.find<AuthControllerImp>(); // نستخدم find لأننا قمنا بـ put سابقاً، أو نعيد الحقن للأمان

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0.0,
        title: Text('signup'.tr,
            style: Theme.of(context).textTheme.displayLarge!.copyWith(color: AppColors.grey)),
        centerTitle: true,
      ),
      body: GetBuilder<AuthControllerImp>(
        builder: (controller) => 
        controller.statusRequest == StatusRequest.loading 
        ? const Center(child: CircularProgressIndicator()) 
        : Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
          child: Form(
            key: controller.formstate, // نفس المفتاح لكن يتم إعادة تعيينه في onInit
            child: ListView(children: [
              const SizedBox(height: 20),
              Text("welcome_back".tr, textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 10),
              Text("signup".tr, textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 45),

              // اسم المستخدم
              CustomTextFormAuth(
                isNumber: false,
                valid: (val) {
                  if (val!.length < 4) return "الاسم يجب أن يكون أكبر من 4 أحرف";
                  return null;
                },
                mycontroller: controller.username,
                hinttext: "username".tr,
                iconData: Icons.person_outline,
                labeltext: "username".tr,
              ),

              // البريد الإلكتروني
              CustomTextFormAuth(
                isNumber: false,
                valid: (val) {
                   if (!GetUtils.isEmail(val!)) return "Email not valid";
                   return null;
                },
                mycontroller: controller.email,
                hinttext: "email".tr,
                iconData: Icons.email_outlined,
                labeltext: "email".tr,
              ),

              // الهاتف
              CustomTextFormAuth(
                isNumber: true,
                valid: (val) {
                   if (val!.length < 9) return "Phone not valid";
                   return null;
                },
                mycontroller: controller.phone,
                hinttext: "phone".tr,
                iconData: Icons.phone_android_outlined,
                labeltext: "phone".tr,
              ),

              // كلمة المرور
              CustomTextFormAuth(
                obscureText: controller.isShowPassword,
                onTapIcon: () {
                  controller.showPassword();
                },
                isNumber: false,
                valid: (val) {
                  if (val!.length < 6) return "Password too short";
                  return null;
                },
                mycontroller: controller.password,
                hinttext: "password".tr,
                iconData: controller.isShowPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                labeltext: "password".tr,
              ),
              
              CustomButtonAuth(
                text: "signup".tr,
                onPressed: () {
                  controller.signUp();
                },
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("dont_have_account".tr), // "لديك حساب؟" (تحتاج تعديل النص في الترجمة ليكون منطقياً هنا)
                  InkWell(
                    onTap: () {
                      controller.goToLogin();
                    },
                    child: Text("login".tr,
                        style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold)),
                  )
                ],
              )
            ]),
          ),
        ),
      ),
    );
  }
}