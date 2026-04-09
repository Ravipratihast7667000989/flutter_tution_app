import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Screen/Attendence%20Screen/attendence_screen.dart';
import 'package:untitled/Screen/Invoice%20Screen/invoice_screen.dart';
import 'package:untitled/Screen/Profile%20Screen/profile_screen.dart';
import 'package:untitled/Screen/Setting%20Screen/setting_screen.dart';
import '../Exams/exams.dart';
import '../History Screen/history_screen.dart';
import '../Payment History/payment_history_screen.dart';
import '../Recept Screen/recept_screen.dart';
import '../Result Screen/result_screen.dart';

class DashboardScreen extends StatefulWidget {
   final token;
  const DashboardScreen({super.key, required this.token});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
// late String? name;
// late String? image;
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     Map<String,dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
//     name = jwtDecodedToken['name'];
//     image =jwtDecodedToken['image'];
//   }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SettingScreen()),
              );
            },
            icon: Icon(Icons.settings, size: 30),
          ),
        ],
        title: Text(
          "DashBoard",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            SizedBox(height: 20.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>ProfileScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/personicon.png", height: 100.h),
                        Text(
                          "Profile",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    //action
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>ExamsScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/exam.png", height: 100.h),
                        Text(
                          "Exam",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InkWell(
                  onTap: (){
                    // navigate invoice screen
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>InvoiceScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/fees.png", height: 100.h),
                        Text(
                          "Fees",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    //action
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>ResultScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/result.png", height: 100.h),
                        Text(
                          "Result",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: (){
                    // action
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> HistoryScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/graph.png", height: 100.h),
                        Text(
                          "History",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    // action
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> ReceptScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/receptman.png", height: 100.h),
                        Text(
                          "Recept",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: (){
                    // action
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> AttendenceScreen(),),);


                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/attendence.png", height: 100.h,fit: BoxFit.cover,),
                        Text(
                          "Attendence",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: (){
                    //action
                    Navigator.push(context, MaterialPageRoute(builder: (_)=> PaymentHistoryScreen(),),);
                  },
                  child: Card(
                    child: Column(
                      children: [
                        Image.asset("assets/history.png", height: 100.h),
                        Text(
                          "Payment",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h,)
          ],
        ),
      ),
    );
  }
}
