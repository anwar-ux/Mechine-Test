import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_app/data/services/api_services.dart';
import 'package:student_app/screens/login_screen.dart';

class RegisterController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final loading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void onClose() {
    emailController.clear();
    passwordController.clear();
    nameController.clear();
    confirmPasswordController.clear();
    super.onClose();
  }

  void registerUser()async {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
    String name = nameController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty && confirmPassword.isNotEmpty) {
      
      loading.value = true;
      
      await ApiServices().register(email, password, name, confirmPassword);
      loading.value = false;
      Get.snackbar("Success", "User registered successfully");
      Get.to(() => const LoginScreen());
    } else {
      Get.snackbar("Error", "Please fill in all fields");
    }
  }
}
