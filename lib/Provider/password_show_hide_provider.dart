import 'package:flutter/material.dart';

class PasswordShowHideProvider extends ChangeNotifier{

  bool  passwordVisible = true;

  bool get ispasswordVisible => passwordVisible;

  void PasswordVisibility(){
    passwordVisible =!passwordVisible;
    notifyListeners();

  }
}