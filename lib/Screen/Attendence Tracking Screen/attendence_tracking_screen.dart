import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:remixicon/remixicon.dart';

class AttendenceTrackingScreen extends StatefulWidget {
   AttendenceTrackingScreen({super.key});

  @override
  State<AttendenceTrackingScreen> createState() => _AttendenceTrackingScreenState();
}

class _AttendenceTrackingScreenState extends State<AttendenceTrackingScreen> {
  String twoDigitNumber (dynamic number){
    String numStr = number.toString();
    if(numStr.length <= 2){
      return numStr;
    }else{
      return "${numStr.substring(0,2)}...";
    }
  }

int currentPage = 1;

  int itemPerPage =5;

  List<String> students =
      List.generate(30, (index)=>"Student ${index + 1}");

  List<String> get paginatedData {
    final start = (currentPage - 1) * itemPerPage;
    final end = start + itemPerPage;
    return students.sublist(
      start,end > students.length ? students.length:end,
    );
  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, ),
        ),
        title: AutoSizeText("Student Attendance"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 40.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                        color: Colors.green,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Icons.check_circle,color: Colors.white,),
                        AutoSizeText("Present",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                        AutoSizeText(twoDigitNumber(70),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)
                      ],

                    ),
                  ),
                  Container(
                    height: 40.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Remix.close_circle_fill,color: Colors.white,),
                        AutoSizeText("Absent",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                        AutoSizeText(twoDigitNumber(7),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),overflow: TextOverflow.ellipsis,)
                      ],

                    ),
                  ),
                  Container(
                    height: 40.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Remix.time_line,color: Colors.white,),
                        AutoSizeText("Absent",style: TextStyle(color: Colors.white),),
                        AutoSizeText(twoDigitNumber(700),style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)
                      ],

                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h,),
              TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Remix.search_line),
                  fillColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white : Colors.grey[5],
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(10)
                  )

                ),
              ),
              SizedBox(height: 20.h,),
              Card(
                child: ListTile(
                  leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
                  title: AutoSizeText("James Smith",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
                  trailing: Container(
                    height: 25.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Icons.check_circle,color: Colors.white,),
                        AutoSizeText("Present",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                                            ],

                    ),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
                  title: AutoSizeText("James Smith",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
                  trailing: Container(
                    height: 25.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Remix.close_circle_fill,color: Colors.white,),
                        AutoSizeText("Present",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      ],

                    ),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
                  title: AutoSizeText("James Smith",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
                  trailing: Container(
                    height: 25.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(Remix.time_line,color: Colors.white,),
                        AutoSizeText("Late",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      ],

                    ),
                  ),
                ),
              ),
              // Expanded(
              //     child: ListView.builder(
              //       itemCount: paginatedData.length,
              //         itemBuilder: (context , index){
              //         return Card(
              //           child: ListTile(
              //             /// (paginatedData[index])
              //             leading: Image.asset("assets/person.png",fit: BoxFit.cover,),
              //             title: AutoSizeText("Johan",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
              //             subtitle: AutoSizeText("8:00 AM",style: TextStyle(fontSize: 14,color: Colors.grey),),
              //             trailing: Container(
              //               height: 25.h,
              //               width: 100.w,
              //               decoration: BoxDecoration(
              //                 color: Colors.orange,
              //                 borderRadius: BorderRadius.circular(5),
              //               ),
              //               child: Row(
              //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
              //                 children: [
              //                   Icon(Remix.time_line,color: Colors.white,),
              //                   AutoSizeText("Late",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
              //                 ],
              //
              //               ),
              //             ),
              //
              //           ),
              //         );
              //         }
              //     ),
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     ElevatedButton(
              //         onPressed: currentPage > 1 ? (){
              //           setState(() {
              //             currentPage--;
              //           });
              //         } :null,
              //         child: Text("Previous")
              //     ),
              //     SizedBox(width: 10.w,),
              //     Text('page $currentPage'),
              //     SizedBox(width: 10.w,),
              //     ElevatedButton(
              //         onPressed: currentPage * itemPerPage < students.length ? (){
              //           setState(() {
              //             currentPage ++;
              //           });
              //         }:null, child: Text("Next"),
              //     ),
              //   ],
              // )
            ],
          ),
        ),
      ),

    );

  }
}
