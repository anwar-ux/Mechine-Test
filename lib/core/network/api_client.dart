import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:student_app/core/constants/constants.dart';
import 'package:student_app/core/utils/shared_preferences.dart';
import '../../data/models/student_model.dart';

class ApiClient {
  static const String baseUrl = Constants.baseUrl;

  /// REGISTER
  Future<bool> register({required String email, required String password, required String name, required String confirmPassword}) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}register'),
        headers: {"Accept": "application/json", "Content-Type": "application/json"},
        body: jsonEncode({"name": name, "email": email, "password": password, "password_confirmation": confirmPassword}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log('Registration successful: $data');
        Get.snackbar("Success", "Registration successful");
        return true;
      } else {
        log('Registration failed: ${response.statusCode}');
        log('Response body: ${response.body}');
        Get.snackbar("Error", "Registration failed");
        return false;
      }
    } catch (e, stack) {
      log("Register Exception: $e", stackTrace: stack);
      return false;
    }
  }

  /// LOGIN
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}login'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        body: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log('Login successful: ${data['token']}');
        await SharedPreferencesUtil.saveToken(data['token']);
        return true;
      } else {
        log('Login failed: ${response.statusCode}');
        log('Response body: ${response.body}');
        return false;
      }
    } catch (e, stack) {
      log("Login Exception: $e", stackTrace: stack);
      return false;
    }
  }

  /// FETCH STUDENTS
  Future<List<Student>> fetchData() async {
    try {
      final String? token = await SharedPreferencesUtil.getToken();
      if (token == null) {
        throw Exception('No token found. Please login first.');
      }

      final response = await http.get(
        Uri.parse('${baseUrl}students'),
        headers: {'Authorization': 'Bearer $token', 'Accept': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        log('Data fetched successfully');
        log('Response body: $data');
        final List<Student> students = (data['data'] as List).map((studentJson) => Student.fromJson(studentJson)).toList();
        return students;
      } else {
        log('Fetch failed: ${response.statusCode}');
        log('Response body: ${response.body}');
        return [];
      }
    } catch (e, stack) {
      log("Fetch Exception: $e", stackTrace: stack);
      return [];
    }
  }

  Future<void> addStudent(
      {required String name, required String phone, required String className, required List<String> subjects, required File? imageFile}) async {
    try {
      var url = Uri.parse('${baseUrl}students');
      final String? token = await SharedPreferencesUtil.getToken();

      var request = http.MultipartRequest("POST", url);
      request.headers['Authorization'] = "Bearer $token";
      request.headers['Accept'] = "application/json";

      request.fields['name'] = name.trim();
      request.fields['phone'] = phone.trim();
      request.fields['class'] = className.trim();

      for (int i = 0; i < subjects.length; i++) {
        request.fields['subjects[$i]'] = subjects[i];
      }

      if (imageFile?.path != null) {
        request.files.add(await http.MultipartFile.fromPath('photo', imageFile!.path));
      }

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(responseData);
        Get.snackbar("Success", "Student Registered: ${jsonResponse["message"] ?? "Done"}");
      } else {
        Get.snackbar("Error", "Failed: $responseData");
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
    }
  }
}
