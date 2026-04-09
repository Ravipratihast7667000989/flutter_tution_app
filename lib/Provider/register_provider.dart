// import 'dart:io';
// import 'package:flutter/material.dart';
//
// import '../Model/User Registration/user_registration.dart';
// import '../Services/Api Services/api_services.dart';
//
// class RegistrationProvider extends ChangeNotifier {
//   final firstnameController = TextEditingController();
//   final lastnameController = TextEditingController();
//   final phoneNumberController = TextEditingController();
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();
//
//   File? image;
//   bool isLoading = false;
//
//   void setImage(File file) {
//     image = file;
//     notifyListeners();
//   }
//
//   Future<void> register(BuildContext context) async {
//     // image == null ||
//     if (
//         firstnameController.text.isEmpty ||
//         lastnameController.text.isEmpty ||
//         phoneNumberController.text.isEmpty ||
//         emailController.text.isEmpty ||
//         passwordController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             "All fields required",
//             style: TextStyle(color: Colors.red),
//           ),
//         ),
//       );
//       return;
//     }
//
//     isLoading = true;
//     notifyListeners();
//
//     final model = UserRegistration(
//       firstname: firstnameController.text,
//       lastname: lastnameController.text,
//       phoneNumber: phoneNumberController.text,
//       email: emailController.text,
//       password: passwordController.text,
//       image: image!.path,
//     );
//
//     bool success = await ApiService.registerUser(
//       body: model.toJson(),
//       image: image!,
//       firstnameController: firstnameController.text,
//       lastnameController: lastnameController.text,
//       phoneNumberController: phoneNumberController.text,
//       emailController: emailController.text,
//       passwordController: passwordController.text,
//       imageFile: image!,
//     );
//
//     isLoading = false;
//     notifyListeners();
//
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           success ? "Registration Successful" : "Registration Failed",
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     firstnameController.dispose();
//     lastnameController.dispose();
//     phoneNumberController.dispose();
//     emailController.dispose();
//     passwordController.dispose();
//     super.dispose();
//   }
// }
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:untitled/Services/Api%20Services/api_services.dart';
import '../Model/User Registration/user_registration.dart';

class RegistrationProvider with ChangeNotifier {

  UserRegistration? user;
  String? token;

  // bool isLoggedIn = false;
  bool isLoading = false;

  final ApiService api = ApiService();

  Future<void> registerUser({
    required String firstname,
    required String lastname,
    required String phoneNumber,
    required String email,
    required String password,
    File? profileImage,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      var uri = Uri.parse("http://localhost:5000/api/auth/register");
      var request = http.MultipartRequest('POST', uri);

      // Add text fields
      request.fields['firstname'] = firstname;
      request.fields['lastname'] = lastname;
      request.fields['phoneNumber'] = phoneNumber;
      request.fields['email'] = email;
      request.fields['password'] = password;

      // Add image if selected
      if (profileImage != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image', profileImage.path),
        );
      }

      var response = await request.send();

      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        print("Success: $responseBody");
      } else {
        print("Failed: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}