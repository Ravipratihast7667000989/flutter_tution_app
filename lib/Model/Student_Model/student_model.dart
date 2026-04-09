class Student {
  final int id;
  final String name;
  final String rollNo;
  String status;

  Student({
    required this.id,
    required this.name,
    required this.rollNo,
    this.status = "",
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      rollNo: json['rollNo'],
      status: json['status'] ?? "",
    );
  }
}