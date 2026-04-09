import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../Model/User Registration/user_registration.dart';


class StudentService {
  final String baseUrl = "http://10.88.176.250:5000/api/student";

  Future<UserRegistration> fetchProfile(String id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/profile/$id"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UserRegistration.fromJson(data['data']);
    } else {
      throw Exception("Failed to load profile");
    }
  }
}
