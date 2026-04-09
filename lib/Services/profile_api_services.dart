import 'dart:convert';
import 'package:http/http.dart' as http;

import '../Model/User Registration/user_registration.dart';


class ProfileApi {
  static Future<UserRegistration?> fetchProfile(String token) async {
    final response = await http.get(
      Uri.parse("http://yourip:5000/api/profile"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return UserRegistration.fromJson(data['data']);
    } else {
      return null;
    }
  }
}
