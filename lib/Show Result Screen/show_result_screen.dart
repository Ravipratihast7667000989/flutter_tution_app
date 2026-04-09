import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Widgets/custom_button.dart';

import '../Widgets/custom_input_field.dart';

class ShowResultScreen extends StatelessWidget {
  const ShowResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Show Result"),
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26.h),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CustomInputField(
                prefixIcon: Icon(Icons.search),
                obscureText: false,
                label: "Enter Roll Number",
                keyboardType: TextInputType.number,
                readOnly: false,
              ),
              SizedBox(height: 40.h),
              CustomButton(
                color: Colors.red,
                  child: Text("Search Result",style: TextStyle(color: Colors.white),),
              ),
              SizedBox(height: 100.h),
              Card(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 60.h,
                          width: 80.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage("assets/login.jpg"),
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              "Student Name : Ravi kumar",
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "Student ID : 1298776",
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                            ),
                            SizedBox(height: 20.h),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h),
              Card(
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    TableRow(
                      children: [
                        Text(
                          "Subject",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Grade",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Marks",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    TableRow(children: [Text("Hindi"), Text("A"), Text("70")]),
                    TableRow(
                      children: [Text("English"), Text("A"), Text("70")],
                    ),
                    TableRow(
                      children: [Text("Science"), Text("A"), Text("70")],
                    ),
                    TableRow(
                      children: [Text("Mathamatices"), Text("A"), Text("70")],
                    ),
                    TableRow(
                      children: [Text("Social Science"), Text("A"), Text("70")],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.h,),
              Card(
                child: Column(
                  children: [
                    Text("Results Declaration :Passes"),
                    Text("Results Percentage :50%")
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
