import 'package:flutter/material.dart';

import '../../Model/User Registration/user_registration.dart';
import '../../Services/Fetch All Users For Chat Services/fetch_all_users.dart';

class FetchAllUsersProvider extends ChangeNotifier{
  final FetchAllUsers _apiService = FetchAllUsers();
  List<UserRegistration> _users = [];

  bool _isLoading = false;
  List<UserRegistration>get users => _users;
  bool get isLoading =>_isLoading;
  Future<void> getAllUsers() async {
    _isLoading = true;
    notifyListeners();

    try{
      _users = await _apiService.fetchAllUsers();
    }catch(e){
      print(e.toString());

    }
    _isLoading =false;
    notifyListeners();
  }

}