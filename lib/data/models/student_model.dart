class Student {
  final int id;
  final String name;
  final String phone;
  final String studentClass;
  final List<String> subjects;
  final String photo;

  Student({
    required this.id,
    required this.name,
    required this.phone,
    required this.studentClass,
    required this.subjects,
    required this.photo,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    // Handle subjects whether it's a List or a String
    List<String> subjectsList = [];
    if (json['subjects'] is List) {
      subjectsList = List<String>.from(json['subjects']);
    } else if (json['subjects'] is String) {
      subjectsList = (json['subjects'] as String).split(','); // comma separated
    }

    return Student(
      id: json['id'],
      name: json['name'],
      phone: json['phone'].toString(),
      studentClass: json['class'],
      subjects: subjectsList,
      photo: json['photo'],
    );
  }
}
