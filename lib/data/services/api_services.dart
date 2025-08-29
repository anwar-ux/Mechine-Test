import 'dart:io';

import '../../core/network/api_client.dart';
import '../models/student_model.dart';

class ApiServices {
  final ApiClient _apiClient = ApiClient();

  Future<void> register(String email, String password, String name, String confirmPassword) async {
    await _apiClient.register(email: email, password: password, name: name, confirmPassword: confirmPassword);
  }
  Future<void> login(String email, String password) async {
    await _apiClient.login(email: email, password: password);
  }
  Future<List<Student>> fetchStudents() async {
    return await _apiClient.fetchData();
  }
  Future<void> addStudent({required String name, required String phone, required String className, required List<String> subjects, required File? imageFile}) async {
    await _apiClient.addStudent(name: name, phone: phone, className: className, subjects: subjects, imageFile: imageFile);
  }
}
