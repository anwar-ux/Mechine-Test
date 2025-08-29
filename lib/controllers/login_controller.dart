import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_app/data/services/api_services.dart';
import 'package:student_app/screens/home_screen.dart';

class LoginController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final loading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

@override
  void onClose() {
    emailController.clear();
    passwordController.clear();
    super.onClose();
  }
  void login() async {
    final email = emailController.text;
    final password = passwordController.text;
if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please fill in all fields");
      return;
    }
    loading.value = true;
    await ApiServices().login(email, password);
    loading.value = false;
    Get.to(() => StudentTableScreen());
  }
}
