//
// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// class ProfileViewModel with ChangeNotifier {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   String imageUrl = "";
//
//   Future<void> fetchProfile() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString("token");
//
//     final res = await http.get(
//       Uri.parse("https://smarttution-center.onrender.com/api/profile"),
//       headers: {
//         "Authorization": "Bearer $token",
//       },
//     );
//
//     final data = jsonDecode(res.body);
//
//     if (res.statusCode == 200) {
//       nameController.text = data['name'];
//       emailController.text = data['email'];
//       imageUrl = data['image'];
//
//       notifyListeners();
//     }
//   }
// }
