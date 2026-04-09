
import 'dart:convert';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../Widgets/custom_button.dart';

class ClassScheduleScreen extends StatefulWidget {
  @override
  _ClassScheduleScreenState createState() => _ClassScheduleScreenState();
}

class _ClassScheduleScreenState extends State<ClassScheduleScreen> {
  final nameController = TextEditingController();
  final rollController = TextEditingController();

  DateTime? selectedDate;
  String showDate = "No Date Selected";
  TimeOfDay? selectedTime;
  String showTime = "No Time Selected";

  List<Map<String, String>> studentList = [];

  int? editingIndex;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  /// Load Data
  Future<void> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("students");

    if (data != null) {
      List decoded = jsonDecode(data);
      setState(() {
        studentList = decoded.map((e) => Map<String, String>.from(e)).toList();
      });
    }
  }

  /// Save Data
  Future<void> saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("students", jsonEncode(studentList));
  }

  /// Pick Date
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        showDate = DateFormat('dd-MM-yyyy').format(picked);
      });
    }
  }

  /// Pick Time
  Future<void> pickTime() async {
    TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
        showTime = picked.format(context);
      });
    }
  }

  /// Add / Update
  void submit() {
    if (nameController.text.isEmpty || rollController.text.isEmpty) return;

    String date = selectedDate != null
        ? DateFormat('dd-MM-yyyy').format(selectedDate!)
        : "";
    String time = selectedTime != null ? selectedTime!.format(context) : "";

    Map<String, String> student = {
      "name": nameController.text,
      "roll": rollController.text,
      "date": date,
      "time": time,
    };

    setState(() {
      if (editingIndex == null) {
        studentList.add(student);
      } else {
        studentList[editingIndex!] = student;
        editingIndex = null;
      }
    });

    saveData();
    clearFields();
  }

  void clearFields() {
    nameController.clear();
    rollController.clear();
    selectedDate = null;
    selectedTime = null;
  }

  /// Delete
  void deleteStudent(int index) {
    setState(() {
      studentList.removeAt(index);
    });
    saveData();
  }

  /// Edit
  void editStudent(int index) {
    setState(() {
      editingIndex = index;
      nameController.text = studentList[index]["name"]!;
      rollController.text = studentList[index]["roll"]!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Class Schedule")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Name
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Enter Name",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            /// Roll
            TextField(
              controller: rollController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Roll Number",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            /// Date Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  showDate,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 150.w,
                  child: CustomButton(
                    onTap: pickDate,
                    child: AutoSizeText(
                      "Select Date",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 6),

            /// Time Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  showTime,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                // ElevatedButton(
                //   onPressed: pickTime,
                //   child: Text("Select Time"),
                // ),
                SizedBox(
                  width: 150.w,
                  child: CustomButton(
                    onTap: pickTime,
                    child: AutoSizeText(
                      "Select Time",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            /// Submit
            CustomButton(
              onTap: submit,
              child: AutoSizeText(
                editingIndex == null ? "Add Student" : "Update Student",style: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 20),

            /// List
            Expanded(
              child: ListView.builder(
                itemCount: studentList.length,
                itemBuilder: (context, index) {
                  final student = studentList[index];

                  return Card(
                    child: ListTile(
                      title: Text(student["name"] ?? ""),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Roll: ${student["roll"]}"),
                          Text("Date: ${student["date"]}"),
                          Text("Time: ${student["time"]}"),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => editStudent(index),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () => deleteStudent(index),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
