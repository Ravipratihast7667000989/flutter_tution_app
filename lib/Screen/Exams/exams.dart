import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Exam Date Show Screen/exam_date_show_scrren.dart';
import '../Exam DateSheet Screen/exam_datesheet_screen.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Exams"),
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26),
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
                  Navigator.push(context, MaterialPageRoute(builder: (_)=> ExamDateShowScrren(),),);
                },
                child: Container(
                  width: 120.w,
                  height: 70.h,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Text(
                          "Exam Date",style: TextStyle(
                            fontSize: 12.sp,fontWeight: FontWeight.bold
                        ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: (){
                  // action
                  Navigator.push(context, MaterialPageRoute(builder: (_)=> ExamDatesheetScreen(),),);
                },
                child: Container(
                  width: 120.w,
                  height: 70.h,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Exam Date ",maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(
                          fontSize: 12.sp,fontWeight: FontWeight.bold
                      ),

                      ),
                      Text(
                        "sheet",maxLines: 1,overflow: TextOverflow.ellipsis,style: TextStyle(
                          fontSize: 12.sp,fontWeight: FontWeight.bold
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
