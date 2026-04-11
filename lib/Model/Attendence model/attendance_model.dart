class AttendanceModel {
  final String name;
  final String status;

  AttendanceModel({
    required this.name,
    required this.status,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      name: json['name'],
      status: json['status'],
    );
  }
}