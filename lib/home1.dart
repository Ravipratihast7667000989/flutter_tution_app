import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:untitled/api.dart';

class StudentAttendanceScreen extends StatefulWidget {
  const StudentAttendanceScreen({super.key});

  @override
  State<StudentAttendanceScreen> createState() =>
      _StudentAttendanceScreenState();
}

class _StudentAttendanceScreenState extends State<StudentAttendanceScreen> {
  List<dynamic> students = [];
  bool isLoading = true;
  int lateCount = 0;
  int absentCount = 0;
  int presentCount = 0;

  @override
  void initState() {
    super.initState();
    fetchAttendance();
  }

  Future<void> fetchAttendance() async {
    try {
      final response = await http.get(
        Uri.parse(RestApi.getAllStudentAttendance),
      );

      // print("API Response => ${response.body}");

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        List<dynamic> data = result["students"] ?? result["data"] ?? [];
        int late = 0;
        int present = 0;
        int absent = 0;
        for (var student in data) {
          String status = student["status"]?.toString().toLowerCase() ?? "";

          if (status == "late") {
            late++;
          } else if (status == "present") {
            present++;
          } else if (status == "absent") {
            absent++;
          }
        }

        setState(() {
          students = result["students"] ?? result["data"] ?? [];
          isLoading = false;
          lateCount = late;
          presentCount = present;
          absentCount = absent;
        });

        print("Students => $students");
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Error => $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case "present":
        return Colors.green;
      case "absent":
        return Colors.red;
      case "late":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26.sp),
        ),
        // title: Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     Container(
        //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        //       decoration: BoxDecoration(
        //         color: Colors.red,
        //         borderRadius: BorderRadius.circular(8),
        //       ),
        //       child: Text(
        //         "Late: $lateCount",
        //         style: const TextStyle(
        //           color: Colors.white,
        //           fontWeight: FontWeight.bold,
        //         ),
        //       ),
        //     ),
        //     Container(
        //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        //       decoration: BoxDecoration(
        //         color: Colors.green,
        //         borderRadius: BorderRadius.circular(8),
        //       ),
        //       child: Text(
        //         "Present: $presentCount",
        //         style: const TextStyle(
        //           color: Colors.white,
        //           fontWeight: FontWeight.bold,
        //         ),
        //       ),
        //     ),
        //     Container(
        //       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        //       decoration: BoxDecoration(
        //         color: Colors.yellow,
        //         borderRadius: BorderRadius.circular(8),
        //       ),
        //       child: Text(
        //         "Absent: $absentCount",
        //         style: const TextStyle(
        //           color: Colors.white,
        //           fontWeight: FontWeight.bold,
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : students.isEmpty
          ? const Center(child: Text("No attendance found"))
          : ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                final student = students[index];

                final name = student["studentName"] ?? "Unknown";
                final course = student["course"] ?? "No Course";
                final date = student["date"] ?? "No Date";
                final status = student["status"] ?? "Unknown";

                return Column(
                  children: [
                    Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      elevation: 4,
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.blue.shade100,
                          backgroundImage:
                              student["image"] != null &&
                                  student["image"].toString().isNotEmpty
                              ? NetworkImage(student["image"])
                              : null,
                          child:
                              (student["image"] == null ||
                                  student["image"].toString().isEmpty)
                              ? Text(
                                  name.toString()[0].toUpperCase(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                        ),
                        title: Text(name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [],
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: statusColor(status),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            status,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
