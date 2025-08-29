import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:student_app/data/services/api_services.dart';
import 'package:student_app/screens/home_screen.dart';

class AddStudentController extends GetxController {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final classController = TextEditingController();
  final subjectController = TextEditingController();
  final dummyController = TextEditingController();
  final ImagePicker picker = ImagePicker();
  var imageFile = Rx<File?>(null);

  var subjects = <String>[].obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();


  void clear() {
    nameController.clear();
    phoneController.clear();
    classController.clear();
    subjectController.clear();
    dummyController.clear();
     imageFile.value = null;
  }
  void addSubject() {
    if (subjectController.text.trim().isNotEmpty) {
      subjects.add(subjectController.text.trim());
      subjectController.clear();
    }
  }

  void removeSubject(int index) {
    subjects.removeAt(index);
  }

  void addStudent() async {
    final String name = nameController.text.trim();
    final String phone = phoneController.text.trim();
    final String className = classController.text.trim();
    final List<String> subjects = this.subjects.toList();
    final File? imageFile = this.imageFile.value;

    if (name.isEmpty || phone.isEmpty || className.isEmpty || subjects.isEmpty) {
      Get.snackbar("Error", "Please fill in all fields");
      return;
    }

    // Call the API service to add the student
    await ApiServices().addStudent(
      name: name,
      phone: phone,
      className: className,
      subjects: subjects,
      imageFile: imageFile,
    );
    Get.to(() => const StudentTableScreen());
      nameController.clear();
    phoneController.clear();
    classController.clear();
    subjectController.clear();
    dummyController.clear();
    this.imageFile.value = null;
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      bool granted = false;

      if (source == ImageSource.camera) {
        granted = await Permission.camera.request().isGranted;
      } else if (source == ImageSource.gallery) {
        // For Android 13+ use `Permission.photos`, for older Android use `Permission.storage`
        granted = await Permission.photos.request().isGranted || await Permission.storage.request().isGranted;
      }

      if (!granted) {
        Get.snackbar("Permission Denied", "Please enable ${source == ImageSource.camera ? "camera" : "gallery"} access");
        return;
      }

      final XFile? pickedImage = await picker.pickImage(source: source);

      if (pickedImage != null) {
        imageFile.value = File(pickedImage.path);
      } else {
        Get.snackbar("Cancelled", "No image selected");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }
  }

  void showPickOptions() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text("Take Photo"),
              onTap: () {
                Get.back();
                pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text("Choose from Gallery"),
              onTap: () {
                Get.back();
                pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }
}
