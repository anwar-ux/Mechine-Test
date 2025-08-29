import 'package:get/get.dart';
import 'package:student_app/data/models/student_model.dart';
import 'package:student_app/data/services/api_services.dart';

class HomeController extends GetxController {
  // pagination
  var currentPage = 1.obs;
  final int rowsPerPage = 10;

  // static data
  final List<Student> students = <Student>[].obs;

  // total pages
  int get totalPages => (students.length / rowsPerPage).ceil();
  @override
  void onInit() {
    super.onInit();
    getStudents();
  }

  // get visible rows
  List<Map<String, String>> get visibleRows {
    final start = (currentPage.value - 1) * rowsPerPage;
    final end = (start + rowsPerPage) > students.length ? students.length : (start + rowsPerPage);
    return students
        .sublist(start, end)
        .map((student) => {
              'id': student.id.toString(),
              'name': student.name,
              'class': student.studentClass,
              'phone': student.phone,
              // add other fields as needed
            })
        .toList();
  }

  void getStudents() async {
    try {
      final fetchedStudents = await ApiServices().fetchStudents();
      students.assignAll(fetchedStudents);
    } catch (e) {
      // Handle error
    }
  }

  void changePage(int page) {
    currentPage.value = page;
  }
}
