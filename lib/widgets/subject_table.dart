import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_app/controllers/add_student_controller.dart';

class SubjectTable extends StatelessWidget {
  const SubjectTable({
    super.key,
    required this.controller,
  });

  final AddStudentController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF112B64)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(children: [
          // Header Row
          Container(
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFF112B64)),
              ),
            ),
            child: Row(
              children: [
                const Expanded(
                  flex: 3,
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text(
                      "Subject",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF112B64),
                      ),
                    ),
                  ),
                ),
                // Vertical Divider
                Container(
                  width: 1,
                  height: 45,
                  color: const Color(0xFF112B64),
                ),
                const Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Text(
                      "Actions",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF112B64),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Data Rows
          for (int i = 0; i < controller.subjects.length; i++)
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(controller.subjects[i], textAlign: TextAlign.center),
                  ),
                ),
                Container(
                  width: 1,
                  height: 50,
                  color: const Color(0xFF112B64),
                ),
                Expanded(
                  flex: 2,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          controller.subjectController.text = controller.subjects[i];
                          controller.removeSubject(i); // remove old and wait for re-add
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => controller.removeSubject(i),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ])));
  }
}
