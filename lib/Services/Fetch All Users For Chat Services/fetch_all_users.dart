import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../Model/User Registration/user_registration.dart';

class FetchAllUsers {
  final String baseUrl= "Api";

  Future<List<UserRegistration>> fetchAllUsers() async{
    final response = await http.get(Uri.parse(baseUrl));
    if(response.statusCode == 200){
      List data = jsonDecode(response.body);
      return data.map((e) => UserRegistration.fromJson(e)).toList();

    }else{
      throw Exception("Failed to load user");
    }
  }
}