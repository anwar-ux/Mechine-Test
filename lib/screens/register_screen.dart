import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_app/controllers/register_controller.dart';
import 'package:student_app/core/constants/validations.dart';

import '../widgets/gradient_button.dart';
import '../widgets/text_filed.dart';
import '../widgets/utils.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final controller = Get.put(RegisterController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              Utils.kHeight30,
              TextFiled(controller: controller.nameController, title: "Name",validator: (p0) => Validations.validateName(p0),),
              Utils.kHeight30,
              TextFiled(controller: controller.emailController, title: "Email",validator: (p0) => Validations.validateEmail(p0),),
              Utils.kHeight30,
              TextFiled(controller: controller.passwordController, title: "Password",obscureText: true,validator: (p0) => Validations.validatePassword(p0),),
              Utils.kHeight30,
              TextFiled(controller: controller.confirmPasswordController, title: "Confirm Password",obscureText: true,validator: (p0) => Validations.validateConfirmPassword(p0, controller.passwordController.text),),
              Utils.kHeight30,
              Utils.kHeight30,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => GradientButton(
                      text: controller.loading.value ? "Creating..." : "Create",
                      width: size.width * 0.45,
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          controller.registerUser();
                        }
                      },
                    ),
                  ),
                  GradientButton(
                    text: "Clear",
                    width: size.width * 0.45,
                    onPressed: () {
                      controller.nameController.clear();
                      controller.emailController.clear();
                      controller.passwordController.clear();
                      controller.confirmPasswordController.clear();
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
