import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:untitled/api.dart';

import '../../Model/Attendence model/attendance_model.dart';

class AttendanceService {
  static Future<List<AttendanceModel>> fetchAttendance() async {
    final response = await http.get(
      Uri.parse(RestApi.getAllStudentAttendance),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => AttendanceModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load attendance");
    }
  }
}