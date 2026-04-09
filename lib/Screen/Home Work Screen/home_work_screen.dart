import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeWorkScreen extends StatelessWidget {
  const HomeWorkScreen({super.key});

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
        title: AutoSizeText("Home Work",style: TextStyle(fontSize: 30.sp),),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10,top: 20),
        child: Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 60.w,
                    height: 30.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(5)
                    ),
                    child: Center(child: AutoSizeText("All",style: TextStyle(fontSize: 20.sp),)),
                  ),
                  Container(
                    height: 30.h,
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(5)
                    ),
                    child: Center(child: Row(
                      children: [
                        Icon(Icons.edit,),
                        AutoSizeText("Math",style: TextStyle(fontSize: 20.sp),),
                      ],
                    )),
                  ),
                  Container(
                    height: 30.h,
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(5)
                    ),
                    child: Center(child: Row(
                      children: [
                        Icon(Icons.book,),
                        AutoSizeText("Science",style: TextStyle(fontSize: 20.sp),),
                      ],
                    )),
                  ),
                  Container(
                    height: 30.h,
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(5)
                    ),
                    child: Center(child: Row(
                      children: [
                        Icon(Icons.flag,),
                        AutoSizeText("English",style: TextStyle(fontSize: 20.sp),),
                      ],
                    )),
                  ),
                  Container(
                    width: 60.w,
                    height: 30.h,
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(5)
                    ),
                    child: Center(child: Row(
                      children: [
                        Icon(Icons.bolt,),
                        AutoSizeText("History",style: TextStyle(fontSize: 20.sp),),
                      ],
                    )),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
