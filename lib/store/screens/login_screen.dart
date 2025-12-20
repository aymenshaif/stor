import 'package:aymen/store/screens/admin_dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import '../constanes/constans.dart';
import '../services/auth_service.dart';
import '../controllers/auth_controller.dart';
import 'register_screen.dart';
import 'home_screen_store.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _formKey = GlobalKey<FormState>();
  final AuthController _auth = Get.find<AuthController>();

  Future<void> _login(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    final success = await _auth.doLogin(
      _auth.emailController.text.trim(),
      _auth.passwordController.text.trim(),
    );

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم تسجيل الدخول بنجاح'), backgroundColor: Colors.green),
      );
      if (AuthService.isAdmin) {
        Get.offAll(() => AdminDashboardScreen());
        return;
      }
      Get.offAll(() => HomeScreenStore());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('فشل في تسجيل الدخول. تحقق من البيانات'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(kDefaultPadding),
          child: Column(
            children: [
              SizedBox(height: 50),
              Text('تسجيل الدخول', style: kHeadlineLarge.copyWith(color: Colors.white))
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: -0.2, end: 0),
              SizedBox(height: 10),
              Text('أدخل بياناتك للدخول إلى حسابك', style: kBodyMedium.copyWith(color: Colors.white70))
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 200.ms)
                  .slideY(begin: -0.2, end: 0),
              SizedBox(height: 50),
              Container(
                padding: EdgeInsets.all(kDefaultPadding),
                decoration: BoxDecoration(
                  color: kBackgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4)),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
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
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 400.ms)
                          .slideX(begin: -0.2, end: 0),
                      SizedBox(height: 20),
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
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 600.ms)
                          .slideX(begin: 0.2, end: 0),
                      SizedBox(height: 30),
                      Obx(() {
                        if (_auth.isLoading.value) return const CircularProgressIndicator();
                        return ElevatedButton(
                          onPressed: () => _login(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimaryColor,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 5,
                          ),
                          child: Text('تسجيل الدخول', style: kButtonText),
                        )
                            .animate()
                            .fadeIn(duration: 600.ms, delay: 800.ms)
                            .scale(begin: Offset(0.8, 0.8), end: Offset(1, 1));
                      }),
                      SizedBox(height: 20),
                      TextButton(
                        onPressed: () => Get.to(() => RegisterScreen()),
                        child: Text('ليس لديك حساب؟ سجل الآن', style: TextStyle(color: kPrimaryColor, fontSize: 16)),
                      )
                          .animate()
                          .fadeIn(duration: 600.ms, delay: 1000.ms)
                          .slideY(begin: 0.2, end: 0),
                    ],
                  ),
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 300.ms)
                  .slideY(begin: 0.2, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}
