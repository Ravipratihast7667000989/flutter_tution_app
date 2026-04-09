import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled/Widgets/custom_button.dart';

class StudentAccountScreen extends StatelessWidget {
  const StudentAccountScreen({super.key});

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
        title: AutoSizeText("Student Account"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    maxRadius: 20.r,
                    backgroundImage: AssetImage("assets/person.png"),
                  ),
                  title: Text(
                    "Ravi Kumar",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  subtitle: Text("Grade 8 - Student"),
                  trailing: Container(
                    width: 100.w,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Center(
                      child: Text(
                        "Change Photo",
                        style: TextStyle(fontSize: 14.sp, color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
              ),
              Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text(
                        "Name",
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                      ),
                    ),
                    Divider(thickness: 1.0),
                    ListTile(
                      leading: Icon(Icons.person,size: 40.sp,color: Colors.green,),
                      title: Text(
                        "Ravi Kumar",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      subtitle: Text("Grade 8 - Student"),
                      trailing: Icon(Icons.chevron_right, size: 26.sp),
                    ),
          
                    Divider(thickness: 1.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            "Email",
                            style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 25),
                          child: Container(
                            width: 100.w,
                            height: 25.h,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text(
                                "Change Email",
                                style: TextStyle(fontSize: 14.sp, color: Colors.white),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ),
                          ),
                        ),
                        
                      ],
                    ),
                    Divider(thickness: 1.0),
                    Row(
                      children: [
                        SizedBox(width: 15.w,),
                   Icon(Icons.email,size: 40.sp,color: Colors.green,),
                        SizedBox(width: 20.w,),
                        Text("ravipratihast69@gmail.com",style: TextStyle(fontSize: 14.sp),)
                      ],
                    ),
                    Divider(thickness: 1.0),
                    ListTile(
                      leading: Icon(Icons.phone,size: 40.sp,color: Colors.green,),
                      title: Text(
                        "+917667000989",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      // subtitle: Text("Grade 8 - Student"),
                      trailing:  Container(
                        width: 100.w,
                        height: 25.h,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Center(
                          child: Text(
                            "Change Phone",
                            style: TextStyle(fontSize: 14.sp, color: Colors.white),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ),
                    ),
                    Divider(thickness: 1.0),
                    ListTile(
                      title: Text("Student ID ",style: TextStyle(fontSize: 14.sp),),
                      leading: Icon(Icons.card_travel,color: Colors.green,size: 40.sp,),
                    trailing: Text("STD123456",style: TextStyle(fontSize: 14.sp,fontWeight: FontWeight.bold),),
                    ),
          
                  ],
                ),
              ),
              SizedBox(height: 20.h,),
              Text("Account Settings",style: TextStyle(fontSize: 16.sp),),
              SizedBox(height: 20.h,),
              Card(
                child: ListTile(
                  leading: Icon(Icons.lock,size: 35.sp,color: Colors.yellow,),
                  title: Text("Reset Password",style: TextStyle(fontSize: 14.sp),),
                  trailing: Icon(Icons.chevron_right, size: 26.sp) ,
                
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.link,size: 35.sp,color: Colors.blue,),
                  title: Text("Link Accounts",style: TextStyle(fontSize: 14.sp),),
                  subtitle: Text("Google, Apple"),
                  trailing: Icon(Icons.chevron_right, size: 26.sp) ,
          
                ),
              ),
              Card(
                child: ListTile(
                  leading: Icon(Icons.private_connectivity,size: 35.sp,color: Colors.green,),
                  title: Text("Connect Parent Account",style: TextStyle(fontSize: 14.sp),),
                  trailing: Icon(Icons.chevron_right, size: 26.sp) ,
          
                ),
              ),
              SizedBox(height: 20.h,),
              Center(
                child: CustomButton(
                  onTap: (){
                    // action
                  },
                  color: Colors.red,
                  child: Text("Delete Account",style: TextStyle(color: Colors.white,fontSize: 14.sp),),

                ),
              ),
              SizedBox(height: 30.h,),
            ],
          ),
        ),
      ),
    );
  }
}
