import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_app/controllers/login_controller.dart';
import 'package:student_app/core/constants/validations.dart';
import 'package:student_app/screens/register_screen.dart';
import 'package:student_app/widgets/gradient_button.dart';
import 'package:student_app/widgets/text_filed.dart';
import 'package:student_app/widgets/utils.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final controller = Get.put(LoginController());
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
              Utils.kHeight30,
              TextFiled(
                controller: controller.emailController,
                title: "Email Id",
                validator: (value) => Validations.validateEmail(value),
              ),
              Utils.kHeight30,
              TextFiled(
                controller: controller.passwordController,
                title: "Enter Your Password",
                obscureText: true,
                validator: (value) => Validations.validatePassword(value),
              ),
              Utils.kHeight30,
              Utils.kHeight30,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GradientButton(
                    text: "Login",
                    width: size.width * 0.45,
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        controller.login();
                      }
                    },
                  ),
                  GradientButton(
                    text: "Clear",
                    width: size.width * 0.45,
                    onPressed: () {
                      controller.emailController.clear();
                      controller.passwordController.clear();
                    },
                  ),
                ],
              ),
              Utils.kHeight10,
              GestureDetector(
                child: Text(
                  'Don\'t have an account? Sign up',
                  style: TextStyle(color: Colors.blue),
                ),
                onTap: () {
                  Get.to(() => RegisterScreen());
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
