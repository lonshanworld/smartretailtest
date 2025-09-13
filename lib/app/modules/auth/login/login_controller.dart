import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/services/auth_service.dart';
import 'package:myapp/app/routes/app_routes.dart';

class LoginController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final RxBool isLoading = false.obs;

  Future<void> login() async {
    isLoading.value = true;
    try {
      final success = await _authService.login(
        emailController.text,
        passwordController.text,
      );
      if (success) {
        // On successful login, navigate to the main screen.
        Get.offAllNamed(AppRoutes.main);
      } else {
        // The AuthService will show a snackbar on failure.
      }
    } finally {
      isLoading.value = false;
    }
  }
}
