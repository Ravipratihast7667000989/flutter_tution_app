import 'package:flutter/material.dart';

import '../Model/User Registration/user_registration.dart';
import '../Services/Api Services/student_service.dart';


class StudentViewModel extends ChangeNotifier {
  final StudentService _service = StudentService();

  UserRegistration? student;
  bool loading = false;

  /// Controllers
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final phonenumberController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final studentIdController = TextEditingController();

  Future<void> fetchProfile(String id) async {
    loading = true;
    notifyListeners();

    try {
      student = await _service.fetchProfile(id);

      // Auto fill textfields
      firstnameController.text = student!.firstname!;
      lastnameController.text = student!.lastname!;
      passwordController.text = student!.phoneNumber!;
      emailController.text = student!.email!;
      phonenumberController.text = student!.phoneNumber!;
      studentIdController.text = student!.studentId!;
    } catch (e) {
      debugPrint(e.toString());
    }

    loading = false;
    notifyListeners();
  }

  @override
  void dispose() {

    firstnameController.dispose();
    lastnameController.dispose();
    phonenumberController.dispose();
    emailController.dispose();
    phonenumberController.dispose();
    studentIdController.dispose();
    super.dispose();
  }
}
