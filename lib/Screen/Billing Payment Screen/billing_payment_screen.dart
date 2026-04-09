import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Widgets/custom_button.dart';

class BillingPaymentScreen extends StatelessWidget {
  const BillingPaymentScreen({super.key});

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
        title: AutoSizeText("Billing & Payment"),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20,left: 10,right: 10),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                   Container(
                     height: 60.h,
                     width: 120.w,
                     decoration: BoxDecoration(
                       color: Colors.yellowAccent,
                       borderRadius: BorderRadius.circular(15),
          
                     ),
                     child: Column(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Text("Tution Fees",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: Colors.black),overflow: TextOverflow.ellipsis,maxLines: 1,),
                         Text("\u20B9 23000",style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold,color: Colors.black),overflow: TextOverflow.ellipsis,maxLines: 1,),
          
                       ],
                     ),
                   ),
                    SizedBox(width: 10.w,),
                    Container(
                      height: 60.h,
                      width: 120.w,
                      decoration: BoxDecoration(
                        color: Colors.greenAccent,
                        borderRadius: BorderRadius.circular(15),
          
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Amount Paid",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: Colors.black),overflow: TextOverflow.ellipsis,maxLines: 1,),
                          Text("\u20B9 2300",style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold,color: Colors.black),overflow: TextOverflow.ellipsis,maxLines: 1,),
          
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w,),
                    Container(
                      height: 60.h,
                      width: 120.w,
                      decoration: BoxDecoration(
                        color: Colors.redAccent,
                        borderRadius: BorderRadius.circular(15),
          
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Due Amount",style: TextStyle(fontSize: 12.sp,fontWeight: FontWeight.bold,color: Colors.black),overflow: TextOverflow.ellipsis,maxLines: 1,),
                          Text("\u20B9 20000",style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold,color: Colors.black),overflow: TextOverflow.ellipsis,maxLines: 1,),
          
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h,),
              Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Payment History",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp),),
                  Divider(thickness: 1.0,),
                    ListTile(
                      trailing: Text("Credit Card",style: TextStyle(fontSize: 12.sp),),
                      leading: Text("15 Jan 2025",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                      title: Text("Paid: \u20B920,900 ",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    ),
                    ListTile(
                      trailing: Text("UPI Transfer",style: TextStyle(fontSize: 12.sp),),
                      leading: Text("15 Jan 2025",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                      title: Text("Paid: \u20B920,900 ",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    ),
                    ListTile(
                      trailing: Text("Net Banking",style: TextStyle(fontSize: 12.sp),),
                      leading: Text("15 Jan 2025",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                      title: Text("Paid: \u20B920,900 ",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
          
                  children: [
                  Text("Pay Now",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp),),
                  Divider(thickness: 1.0,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          height: 60.h,
                          width: 150.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 6,
                                  offset: Offset(0, 3)
          
                              ),
          
                            ],
                          ),
                          child: Center(
                            child: ListTile(
                              leading: Icon(Icons.credit_card,color: Colors.blue,size: 30.sp,),
                              title: Text("Credit / Debit Card",style: TextStyle(fontWeight: FontWeight(600),fontSize: 10.sp,color: Colors.black),),
                            ),
                          ),
                        ),
                        Container(
                          height: 60.h,
                          width: 150.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 9,
                                offset: Offset(0, 3)
          
                              ),
          
                            ],
                          ),
                          child: Center(
                            child: ListTile(
                              leading: Image.asset("assets/upi.png"),
                              title: Text("UPI Transfer",style: TextStyle(fontWeight: FontWeight(600),fontSize: 10.sp,color: Colors.black),),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20.h,),
                ],
                ),
              ),
              SizedBox(height: 35.h,),
              CustomButton(
                onTap: (){
                  // action
                },
                child: Text("Proceed to Pay",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16.sp,color: Colors.white),),
              )
            ],
          ),
        ),
      ),
    );
  }
}
