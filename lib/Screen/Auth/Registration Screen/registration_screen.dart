import 'dart:io';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:untitled/Constant/constant.dart';
import 'package:untitled/Screen/Auth/Login%20Screen/login_scrren.dart';
import 'package:untitled/Widgets/custom_button.dart';
import '../../../Widgets/custom_input_field.dart';
import '../../../api.dart';

class RegistrationScreen extends StatefulWidget {
  RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final firstnameController = TextEditingController();

  final lastnameController = TextEditingController();

  final phoneController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool isLoading = false;

  // Future<void> registerApi(BuildContext context) async {
  Future<void> registerApi(BuildContext context) async {
    setState(() => isLoading = true);
    try {
      var uri = Uri.parse(RestApi.register);

      var request = http.MultipartRequest("POST", uri);

      // 🔹 Text fields
      request.fields['firstname'] = firstnameController.text.trim();
      request.fields['lastname'] = lastnameController.text.trim();
      request.fields['mobileNumber'] = phoneController.text.trim();
      request.fields['email'] = emailController.text.trim();
      request.fields['password'] = passwordController.text.trim();

      // 🔹 Image (optional)
      if (imageFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'userimage', // ⚠️ must match backend field name
            imageFile!.path,
          ),
        );
      }

      // 🔹 Send request
      var response = await request.send();

      // 🔹 Read response
      var responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200 || response.statusCode == 201) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Center(child: Text("Registration successful")),
          ),
        );
        print(response);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Center(child: Text("Registration failed: $responseBody")),
          ),
        );
      }
      setState(() => isLoading = false);
    } catch (e) {
      print(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Center(child: Text("No internet connection"))),
      );
    }
  }

  File? imageFile;

  Future pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26.sp),
        ),
        title: Text(
          "Registration",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26.sp),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              GestureDetector(
                onTap: pickImage,
                child: CircleAvatar(
                  radius: 50.sp,
                  backgroundColor: Colors.grey.shade300,
                  backgroundImage: imageFile != null
                      ? FileImage(imageFile!)
                      : null,
                  child: imageFile == null
                      ? const Icon(Icons.camera_alt, size: 60)
                      : null,
                ),
              ),

              SizedBox(height: 49),
              CustomInputField(
                controller: firstnameController,
                readOnly: false,
                obscureText: false,
                label: 'Enter First Name',
                keyboardType: null,
              ),
              SizedBox(height: 20.h),
              CustomInputField(
                controller: lastnameController,
                readOnly: false,
                obscureText: false,
                label: 'Enter Last Name',
                keyboardType: null,
              ),
              SizedBox(height: 20.h),
              CustomInputField(
                controller: phoneController,
                readOnly: false,
                obscureText: false,
                label: 'Enter Mobile Number',
                keyboardType: null,
              ),
              SizedBox(height: 20.h),
              CustomInputField(
                controller: emailController,
                readOnly: false,
                obscureText: false,
                label: 'Enter Email-ID',
                keyboardType: null,
              ),
              SizedBox(height: 20.h),
              CustomInputField(
                controller: passwordController,
                readOnly: false,
                obscureText: false,
                label: 'Create Password',
                keyboardType: null,
              ),
              SizedBox(height: 40.h),
              CustomButton(
                onTap: () {
                  registerApi(context);
                },
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      )
                    : AutoSizeText(
                        "Register",
                        style: TextStyle(color: buttonTextColor),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
