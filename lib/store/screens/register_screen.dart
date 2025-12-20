import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constanes/constans.dart';
import '../controllers/auth_controller.dart';
import 'home_screen_store.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final AuthController _auth = Get.find<AuthController>();

  Future<void> _register(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    if (_auth.passwordController.text != _auth.confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('كلمات المرور غير متطابقة'), backgroundColor: Colors.red));
      return;
    }
    final success = await _auth.doRegister(
      _auth.nameController.text.trim(),
      _auth.emailController.text.trim(),
      _auth.passwordController.text.trim(),
    );
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إنشاء الحساب بنجاح'), backgroundColor: Colors.green));
      Get.offAll(() => const HomeScreenStore());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('فشل في إنشاء الحساب. البريد الإلكتروني موجود بالفعل'), backgroundColor: Colors.red));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(kDefaultPadding),
          child: Column(
            children: [
              const SizedBox(height: 50),
              Text('إنشاء حساب جديد', style: kHeadlineLarge.copyWith(color: Colors.white)),
              const SizedBox(height: 10),
              Text('أدخل بياناتك لإنشاء حساب جديد', style: kBodyMedium.copyWith(color: Colors.white70)),
              const SizedBox(height: 50),
              Container(
                padding: const EdgeInsets.all(kDefaultPadding),
                decoration: BoxDecoration(
                  color: kBackgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _auth.nameController,
                        decoration: InputDecoration(
                          labelText: 'الاسم الكامل',
                          labelStyle: TextStyle(color: kTextColor),
                          prefixIcon: Icon(Icons.person, color: kBlueColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kBlueColor)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kPrimaryColor, width: 2)),
                        ),
                        validator: (value) => (value == null || value.isEmpty) ? 'يرجى إدخال الاسم' : null,
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _auth.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'البريد الإلكتروني',
                          labelStyle: TextStyle(color: kTextColor),
                          prefixIcon: Icon(Icons.email, color: kBlueColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kBlueColor)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kPrimaryColor, width: 2)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى إدخال البريد الإلكتروني';
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) return 'يرجى إدخال بريد إلكتروني صحيح';
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _auth.passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'كلمة المرور',
                          labelStyle: TextStyle(color: kTextColor),
                          prefixIcon: Icon(Icons.lock, color: kBlueColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kBlueColor)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kPrimaryColor, width: 2)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'يرجى إدخال كلمة المرور';
                          if (value.length < 6) return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: _auth.confirmPasswordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'تأكيد كلمة المرور',
                          labelStyle: TextStyle(color: kTextColor),
                          prefixIcon: Icon(Icons.lock_outline, color: kBlueColor),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kBlueColor)),
                          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: kPrimaryColor, width: 2)),
                        ),
                        validator: (value) => (value == null || value.isEmpty) ? 'يرجى تأكيد كلمة المرور' : null,
                      ),
                      const SizedBox(height: 20),
                      Obx(() => _auth.isLoading.value
                          ? const CircularProgressIndicator()
                          : ElevatedButton(
                              onPressed: () => _register(context),
                              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                              child: Text('إنشاء الحساب', style: kButtonText),
                            )),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
