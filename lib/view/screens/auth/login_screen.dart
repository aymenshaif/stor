// Login screen
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/class/status_request.dart';
import '../../../core/constants/app_colors.dart';
// import '../../../core/functions/validinput.dart'; // سننشئ دالة التحقق بالأسفل
import '../../../view/widgets/auth/custombuttonauth.dart';
import '../../../view/widgets/auth/customtextformauth.dart';
import 'auth_controller.dart'; // استيراد الكونترولر

class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن الكونترولر (Dependency Injection)
    Get.put(AuthControllerImp());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        elevation: 0.0,
        title: Text('login'.tr, // ترجمة "تسجيل الدخول"
            style: Theme.of(context).textTheme.displayLarge!.copyWith(color: AppColors.grey)),
        centerTitle: true,
      ),
      // GetBuilder للاستماع لتغيرات الحالة (التحميل، إظهار الباسوورد)
      body: GetBuilder<AuthControllerImp>(
        builder: (controller) => 
        // في حال كان هناك تحميل نعرض دائرة، وإلا نعرض الفورم
        controller.statusRequest == StatusRequest.loading 
        ? const Center(child: CircularProgressIndicator()) 
        : Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
          child: Form(
            key: controller.formstate,
            child: ListView(children: [
              const SizedBox(height: 20),
              // العنوان الترحيبي
              Text("welcome_back".tr, textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayLarge),
              const SizedBox(height: 10),
              Text("sign_in_msg".tr, textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 45),
              
              // حقل الإيميل
              CustomTextFormAuth(
                isNumber: false,
                valid: (val) {
                   // تحقق بسيط، سنحسنه بدالة validinput
                   if (val!.isEmpty) return "لا يمكن أن يكون الحقل فارغاً";
                   if (!GetUtils.isEmail(val)) return "بريد إلكتروني غير صالح";
                   return null;
                },
                mycontroller: controller.email,
                hinttext: "email".tr,
                iconData: Icons.email_outlined,
                labeltext: "email".tr,
              ),

              // حقل كلمة المرور
              CustomTextFormAuth(
                obscureText: controller.isShowPassword, // الربط مع المتغير
                onTapIcon: () {
                  controller.showPassword(); // استدعاء دالة الإظهار
                },
                isNumber: false,
                valid: (val) {
                  if (val!.isEmpty) return "لا يمكن أن يكون الحقل فارغاً";
                  return null;
                },
                mycontroller: controller.password,
                hinttext: "password".tr,
                iconData: controller.isShowPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                labeltext: "password".tr,
              ),
              
              // زر تسجيل الدخول
              CustomButtonAuth(
                text: "login".tr,
                onPressed: () {
                  controller.login();
                },
              ),
              const SizedBox(height: 30),
              
              // رابط الذهاب لإنشاء حساب
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("dont_have_account".tr),
                  InkWell(
                    onTap: () {
                      controller.goToSignUp();
                    },
                    child: Text("signup".tr,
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