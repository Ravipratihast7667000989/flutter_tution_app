import 'dart:io';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:untitled/Screen/Attendence%20Tracking%20Screen/attendence_tracking_screen.dart';
import 'package:untitled/Widgets/custom_input_field.dart';

import '../../Widgets/custom_button.dart';

class AttendenceDetailsScreen extends StatefulWidget {
  const AttendenceDetailsScreen({super.key});

  @override
  State<AttendenceDetailsScreen> createState() =>
      _AttendenceDetailsScreenState();
}

class _AttendenceDetailsScreenState extends State<AttendenceDetailsScreen> {
  String selectedValue = "Present";
  List<String> items = ["Present", "Absent", "Late"];

  MaterialColor? getStatusColors(String? value) {
    switch (value) {
      case "Present":
        return Colors.green;
      case "Absent":
        return Colors.red;
      case "Late":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  final TextEditingController studentnameController = TextEditingController();

  Future<void> registerApi(BuildContext context) async {
    bool isLoading;
    setState(() => isLoading = true);
    try {
      var uri = Uri.parse("http://10.188.16.250:5000/api/auth/attendence");

      var request = http.MultipartRequest("POST", uri);

      // 🔹 Text fields

      request.fields['studentName'] = studentnameController.text.trim();
      request.fields['status'] = selectedValue.toLowerCase();

      // 🔹 Image (optional)
      if (imageFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'image', // ⚠️ must match backend field name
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
          MaterialPageRoute(builder: (context) => AttendenceTrackingScreen()),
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
          MaterialPageRoute(builder: (_) => AttendenceTrackingScreen()),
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
          icon: Icon(Icons.arrow_back_ios, size: 26),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Card(
                  child: AutoSizeText(
                    " ADD STUDENT ATTENDENCE",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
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
              SizedBox(height: 30.h),
              CustomInputField(
                controller: studentnameController,
                readOnly: false,
                obscureText: false,
                label: 'Enter Student Name',
                keyboardType: null,
              ),
              SizedBox(height: 30.h),
              DropdownButtonFormField<String>(
                isExpanded: true,
                icon: Icon(Icons.arrow_drop_down),
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 18,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey, width: 1.5),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: "Select Status",
                ),
                value: selectedValue,
                items: ["Present", "Absent", "Late"]
                    .map(
                      (status) => DropdownMenuItem(
                        value: status,
                        child: Text(
                          status,
                          style: TextStyle(color: getStatusColors(status)),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedValue = value!;
                  });
                },
              ),
              SizedBox(height: 30.h),
              CustomButton(
                onTap: () {
                  // action
                  registerApi(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Center(
                        child: Text('Student Attendence Add Sucessfully !'),
                      ),
                    ),
                  );
                },
                child: AutoSizeText(
                  "Attendence Add",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
