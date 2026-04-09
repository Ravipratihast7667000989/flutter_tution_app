import 'package:flutter/material.dart';

class ValitetorProvider extends ChangeNotifier {
  String? email;
  String? emailError;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? password;


  void validateEmail(String value) {
    if (value.isEmpty) {
      emailError = 'Email cannot be empty';
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(value)) {
      emailError = 'Enter a valid email';
    } else {
      emailError = null;
      email = value;
    }
    notifyListeners();
  }

  bool validateForm() {
    validateEmail(email ?? '');
    return emailError == null;
  }


}
