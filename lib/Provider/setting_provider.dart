import 'package:flutter/material.dart';

class SettingProvider extends ChangeNotifier{
  int count = 0;

  void Increment (){
    count++;
    notifyListeners();
  }

  void Decrement (){
    if(count >0){
      count--;
    }

    notifyListeners();

  }
}