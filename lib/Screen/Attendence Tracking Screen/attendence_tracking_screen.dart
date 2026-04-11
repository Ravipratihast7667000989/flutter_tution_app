// import 'package:auto_size_text/auto_size_text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:remixicon/remixicon.dart';
//
// class AttendenceTrackingScreen extends StatefulWidget {
//    AttendenceTrackingScreen({super.key});
//
//   @override
//   State<AttendenceTrackingScreen> createState() => _AttendenceTrackingScreenState();
// }
//
// class _AttendenceTrackingScreenState extends State<AttendenceTrackingScreen> {
//   String twoDigitNumber (dynamic number){
//     String numStr = number.toString();
//     if(numStr.length <= 2){
//       return numStr;
//     }else{
//       return "${numStr.substring(0,2)}...";
//     }
//   }
//
// int currentPage = 1;
//
//   int itemPerPage =5;
//
//   List<String> students =
//       List.generate(30, (index)=>"Student ${index + 1}");
//
//   List<String> get paginatedData {
//     final start = (currentPage - 1) * itemPerPage;
//     final end = start + itemPerPage;
//     return students.sublist(
//       start,end > students.length ? students.length:end,
//     );
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         leading: IconButton(
//           onPressed: () {
//             // action
//             Navigator.pop(context);
//           },
//           icon: Icon(Icons.arrow_back_ios, ),
//         ),
//         title: AutoSizeText("Student Attendance"),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(10.0),
//           child: Column(
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Container(
//                     height: 40.h,
//                     width: 100.w,
//                     decoration: BoxDecoration(
//                         color: Colors.green,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Icon(Icons.check_circle,color: Colors.white,),
//                         AutoSizeText("Present",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
//                         AutoSizeText(twoDigitNumber(70),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)
//                       ],
//
//                     ),
//                   ),
//                   Container(
//                     height: 40.h,
//                     width: 100.w,
//                     decoration: BoxDecoration(
//                       color: Colors.red,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Icon(Remix.close_circle_fill,color: Colors.white,),
//                         AutoSizeText("Absent",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
//                         AutoSizeText(twoDigitNumber(7),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),overflow: TextOverflow.ellipsis,)
//                       ],
//
//                     ),
//                   ),
//                   Container(
//                     height: 40.h,
//                     width: 100.w,
//                     decoration: BoxDecoration(
//                       color: Colors.orange,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Icon(Remix.time_line,color: Colors.white,),
//                         AutoSizeText("Absent",style: TextStyle(color: Colors.white),),
//                         AutoSizeText(twoDigitNumber(700),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)
//                       ],
//
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 20.h,),
//               TextField(
//                 decoration: InputDecoration(
//                   prefixIcon: Icon(Remix.search_line),
//                   fillColor: Theme.of(context).brightness == Brightness.dark
//                     ? Colors.white : Colors.grey[5],
//                   filled: true,
//                   border: OutlineInputBorder(
//                     borderSide: BorderSide.none,
//                     borderRadius: BorderRadius.circular(10)
//                   )
//
//                 ),
//               ),
//               SizedBox(height: 20.h,),
//               Card(
//                 child: ListTile(
//                   leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
//                   title: AutoSizeText("James Smith",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
//                   subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
//                   trailing: Container(
//                     height: 25.h,
//                     width: 100.w,
//                     decoration: BoxDecoration(
//                       color: Colors.green,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Icon(Icons.check_circle,color: Colors.white,),
//                         AutoSizeText("Present",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
//                                             ],
//
//                     ),
//                   ),
//                 ),
//               ),
//               Card(
//                 child: ListTile(
//                   leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
//                   title: AutoSizeText("James Smith",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
//                   subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
//                   trailing: Container(
//                     height: 25.h,
//                     width: 100.w,
//                     decoration: BoxDecoration(
//                       color: Colors.red,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Icon(Remix.close_circle_fill,color: Colors.white,),
//                         AutoSizeText("Present",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
//                       ],
//
//                     ),
//                   ),
//                 ),
//               ),
//               Card(
//                 child: ListTile(
//                   leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
//                   title: AutoSizeText("James Smith",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
//                   subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
//                   trailing: Container(
//                     height: 25.h,
//                     width: 100.w,
//                     decoration: BoxDecoration(
//                       color: Colors.orange,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         Icon(Remix.time_line,color: Colors.white,),
//                         AutoSizeText("Late",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
//                       ],
//
//                     ),
//                   ),
//                 ),
//               ),
//               // Expanded(
//               //     child: ListView.builder(
//               //       itemCount: paginatedData.length,
//               //         itemBuilder: (context , index){
//               //         return Card(
//               //           child: ListTile(
//               //             /// (paginatedData[index])
//               //             leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
//               //             title: AutoSizeText("Johan",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
//               //             subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
//               //             trailing: Container(
//               //               height: 25.h,
//               //               width: 100.w,
//               //               decoration: BoxDecoration(
//               //                 color: Colors.orange,
//               //                 borderRadius: BorderRadius.circular(5),
//               //               ),
//               //               child: Row(
//               //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//               //                 children: [
//               //                   Icon(Remix.time_line,color: Colors.white,),
//               //                   AutoSizeText("Late",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
//               //                 ],
//               //
//               //               ),
//               //             ),
//               //
//               //           ),
//               //         );
//               //         }
//               //     ),
//               // ),
//               // Row(
//               //   mainAxisAlignment: MainAxisAlignment.center,
//               //   children: [
//               //     ElevatedButton(
//               //         onPressed: currentPage > 1 ? (){
//               //           setState(() {
//               //             currentPage--;
//               //           });
//               //         } :null,
//               //         child: Text("Previous")
//               //     ),
//               //     SizedBox(width: 10.w,),
//               //     Text('page $currentPage'),
//               //     SizedBox(width: 10.w,),
//               //     ElevatedButton(
//               //         onPressed: currentPage * itemPerPage < students.length ? (){
//               //           setState(() {
//               //             currentPage ++;
//               //           });
//               //         }:null, child: Text("Next"),
//               //     ),
//               //   ],
//               // )
//             ],
//           ),
//         ),
//       ),
//
//     );
//
//   }
// }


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

