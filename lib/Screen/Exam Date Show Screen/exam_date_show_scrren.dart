import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pretty_animated_text/pretty_animated_text.dart';

class ExamDateShowScrren extends StatelessWidget {
  const ExamDateShowScrren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Show Exam Date"),
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 30.h),
          BlurText(
            text: 'NOTICE FOR EXAM',
            duration: const Duration(seconds: 1),
            type: AnimationType.letter,
            textStyle: const TextStyle(fontSize: 24),
          ),
          Divider(thickness: 2, height: 4, indent: 80, endIndent: 80),
          Divider(thickness: 2, height: 4, indent: 80, endIndent: 80),
          SizedBox(height: 30.h),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Card(
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Exam Date",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "20/May/2026",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(),
                    ],
                  ),
                ],
              ),
            ),
          ),


          Card(
            child: Center(
              child: SpringText(
                text: 'Dears Parents / Guardians and Students The exam which was to be held Tomorrow 20/05/2026',
                duration: const Duration(seconds: 2),
                type: AnimationType.word,
                textStyle: const TextStyle(fontSize: 20),
              ),
            ),
          ),
          SizedBox(height: 30.h,),
          Card(
          child: Center(
          child: SpringText(
    text: 'प्रिय अभिभावक/संरक्षक और विद्यार्थीगण, कल 20/05/2026 को होने वाली परीक्षा के संबंध में सूचना दी जाती है।',
    duration: const Duration(seconds: 2),
    type: AnimationType.word,
    textStyle: const TextStyle(fontSize: 20),
    ),
    ),
    )

        ],
      ),
    );
  }
}
