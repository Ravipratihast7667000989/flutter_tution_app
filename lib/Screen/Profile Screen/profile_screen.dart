import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Widgets/custom_input_field.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController mobileController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  String imageUrl = "";

  @override
  void initState() {
    super.initState();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.get(
      Uri.parse("https://smarttution-center.onrender.com/api/profile"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        firstNameController.text = data['firstname']?.toString() ?? '';
        lastNameController.text = data['lastname']?.toString() ?? '';
        emailController.text = data['email']?.toString() ?? '';
        mobileController.text = data['phoneNumber']?.toString() ?? '';
        imageUrl = data['image']?.toString() ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.transparent,
            expandedHeight: 200,
            stretch: true,
            pinned: true,
            floating: true,
            flexibleSpace: FlexibleSpaceBar(

              background:imageUrl==null ? Image.network(imageUrl, fit: BoxFit.fill):Image.asset("assets/person.png"),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate([
              SizedBox(height: 60.h),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: CustomInputField(
                  controller: firstNameController,
                  readOnly: true,
                  obscureText: false,
                  label: 'First Name',
                  keyboardType: null,
                ),
              ),
              SizedBox(height: 40.h),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: CustomInputField(
                  controller: lastNameController,
                  readOnly: true,
                  obscureText: false,
                  label: 'Last Name',
                  keyboardType: null,
                ),
              ),
              SizedBox(height: 40.h),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: CustomInputField(
                  controller: emailController,
                  readOnly: true,
                  obscureText: false,
                  label: 'E-Mail',
                  keyboardType: null,
                ),
              ),
              SizedBox(height: 40.h),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: CustomInputField(
                  controller: mobileController,
                  readOnly: true,
                  obscureText: false,
                  label: 'Mobile Number',
                  keyboardType: null,
                ),
              ),
              SizedBox(height: 50.h),
            ]),
          ),
        ],
      ),
    );
  }
}
