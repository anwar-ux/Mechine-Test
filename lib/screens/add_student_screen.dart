import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_app/controllers/add_student_controller.dart';
import 'package:student_app/core/constants/validations.dart';
import 'package:student_app/widgets/gradient_button.dart';
import 'package:student_app/widgets/subject_table.dart';
import 'package:student_app/widgets/text_filed.dart';
import 'package:student_app/widgets/utils.dart';

class AddStudentScreen extends StatelessWidget {
  const AddStudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddStudentController());
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Student Personal Details",
          style: TextStyle(color: Colors.white),
        ),
        leading: GestureDetector(
            onTap: () {
              Get.back();
              controller.clear();
            },
            child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white)),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF112B64), Color(0xFFE53935)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 50, left: 14, right: 14, bottom: 14),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                Utils.kHeight30,
                TextFiled(controller: controller.nameController, title: "Name",validator: (p0) => Validations.validateName(p0),),
                Utils.kHeight20,
                TextFiled(controller: controller.phoneController, title: "Phone",validator: (p0) => Validations.validatePhoneNumber(p0),),
                Utils.kHeight20,
                TextFiled(controller: controller.classController, title: "Class",),
                Utils.kHeight20,
                TextFiled(controller: controller.subjectController, title: "Subject"),
                Utils.kHeight30,
                GestureDetector(
                  onTap: () => controller.addSubject(),
                  child: Container(
                      width: 90,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF112B64), Color(0xFFE53935)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                          child: Text('Add',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              )))),
                ),
                Utils.kHeight30,
               SubjectTable(controller: controller),
                Utils.kHeight30,
                TextFiled(
                  controller: controller.dummyController,
                  title: "Upload Your Photo",
                  readOnly: true,
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.drive_folder_upload_outlined),
                    onPressed: () => controller.showPickOptions(),
                  ),
                ),
                Utils.kHeight30,
                Container(
                  width: 250,
                  height: 180,
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFF112B64)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Obx(() {
                    if (controller.imageFile.value != null) {
                      return Image.file(controller.imageFile.value!);
                    } else {
                      return Icon(Icons.image_outlined);
                    }
                  }),
                ),
                Utils.kHeight30,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GradientButton(
                      text: "Save",
                      width: size.width * 0.45,
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          controller.addStudent();
                        }
                      },
                    ),
                    GradientButton(
                      text: "Close",
                      width: size.width * 0.45,
                      onPressed: () {
                        Get.back();
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
