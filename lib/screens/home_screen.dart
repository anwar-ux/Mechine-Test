import 'package:flutter/material.dart';
import 'package:student_app/controllers/home_controller.dart';
import 'package:student_app/screens/add_student_screen.dart';
import 'package:student_app/widgets/data_cell.dart';
import 'package:student_app/widgets/header_cell.dart';
import 'package:student_app/widgets/utils.dart';

import 'package:get/get.dart';

class StudentTableScreen extends StatelessWidget {
  const StudentTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());
    controller.getStudents();
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Student Listing",
          style: TextStyle(color: Colors.white),
        ),
        automaticallyImplyLeading: false,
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
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Color(0xFF112B64)),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 30, bottom: 30),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: GestureDetector(
                      onTap: () => Get.to(const AddStudentScreen()),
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
                          child: Text(
                            'Add New',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Utils.kHeight20,

                // Table
                Obx(
                  () => Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0xFF112B64)),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        // header row
                        Container(
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Color(0xFF112B64)),
                            ),
                          ),
                          child: Row(
                            children: [
                              HeaderCell("S/no", addRightBorder: true, width: size.width * 0.13),
                              HeaderCell("Name", addRightBorder: true, width: size.width * 0.2),
                              HeaderCell("Phone", addRightBorder: true, width: size.width * 0.25),
                              HeaderCell("Class", addRightBorder: true, width: size.width * 0.15),
                              HeaderCell("Actions", addRightBorder: false, width: size.width * 0.17),
                            ],
                          ),
                        ),

                        // data rows
                        for (var student in controller.visibleRows)
                          Row(
                            children: [
                              StudentsDataCell(student["id"]!, addRightBorder: true, width: size.width * 0.13),
                              StudentsDataCell(student["name"]!, addRightBorder: true, width: size.width * 0.2),
                              StudentsDataCell(student["phone"]!, addRightBorder: true, width: size.width * 0.25),
                              StudentsDataCell(student["class"]!, addRightBorder: true, width: size.width * 0.15),
                              StudentsDataCell(
                                "actions",
                                width: size.width * 0.17,
                                addRightBorder: false,
                                isActions: true,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.remove_red_eye_outlined, color: Colors.black87, size: 14),
                                    Icon(Icons.edit_outlined, color: Colors.red, size: 14),
                                    Icon(Icons.delete_outline, color: Colors.black87, size: 14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // pagination
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      for (int i = 1; i <= controller.totalPages; i++)
                        GestureDetector(
                          onTap: () => controller.changePage(i),
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: controller.currentPage.value == i ? Colors.red : Colors.transparent,
                            ),
                            child: Text(
                              "$i",
                              style: TextStyle(
                                color: controller.currentPage.value == i ? Colors.white : Colors.black87,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      const Text("  ....."),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
