import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final isLogged = false.obs;
  final currentUserId = Rxn<int>();
  final isLoading = false.obs;
  // Form controllers for login/register managed by GetX
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  Future<bool> doLogin(String email, String password) async {
    isLoading.value = true;
    try {
      final success = await AuthService.login(email, password);
      if (success) {
        currentUserId.value = AuthService.currentUser?.id;
        isLogged.value = true;
      }
      return success;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> doRegister(String name, String email, String password) async {
    isLoading.value = true;
    try {
      final success = await AuthService.register(name, email, password);
      if (success) {
        currentUserId.value = AuthService.currentUser?.id;
        isLogged.value = true;
      }
      return success;
    } finally {
      isLoading.value = false;
    }
  }

  void login(String userId) {
    currentUserId.value = int.tryParse(userId);
    isLogged.value = true;
  }

  void logout() {
    AuthService.logout();
    currentUserId.value = null;
    isLogged.value = false;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
