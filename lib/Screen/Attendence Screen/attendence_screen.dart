import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Constant/constant.dart';
import '../Attendence Details Screen/attendence_details_screen.dart';
import '../Attendence Tracking Screen/attendence_tracking_screen.dart';

class AttendenceScreen extends StatelessWidget {
  const AttendenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(
              Icons.arrow_back_ios,
              size: 26
          ),
        ),
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(height: 30.h,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
             GestureDetector(
               onTap: (){
                 // action
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>AttendenceTrackingScreen(),),);
               },
               child: Container(
                 width: 120.w,
                 // height: 70.h,
                 decoration: BoxDecoration(
                   color: cardColors,
                   borderRadius: BorderRadius.circular(10.r),
                 ),
                 child: Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Center(
                         child: Column(
                           children: [
                             Padding(
                               padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                               child: AutoSizeText(
                                 "Student",style: TextStyle(
                                   fontSize: 16.sp,fontWeight: FontWeight.bold
                               ),

                               ),
                             ),
                             Padding(
                               padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                               child: AutoSizeText(
                                   "Attendence",style: TextStyle(
                                 fontSize: 16.sp,fontWeight: FontWeight.bold
                               ),

                               ),
                             ),
                           ],
                         ),
                     )
                   ],
                 ),
               ),
             ),
              InkWell(
                onTap: (){
                  // action
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>AttendenceDetailsScreen(),),);
                },
                child: Container(
                  width: 120.w,
                  // height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                      color: cardColors,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                        child: AutoSizeText(
                          "Attendence",style: TextStyle(
                            fontSize: 16.sp,fontWeight: FontWeight.bold
                        ),

                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 5,right: 5,top: 5,bottom: 5),
                        child: AutoSizeText(
                          "Add",style: TextStyle(
                            fontSize: 16.sp,fontWeight: FontWeight.bold
                        ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),

    );
  }
}
