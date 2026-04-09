import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled/Provider/theme_provider.dart';
import 'package:untitled/Screen/App%20Setting%20Screen/app_setting_screen.dart';
import 'package:untitled/Screen/Attendence%20Tracking%20Screen/attendence_tracking_screen.dart';
import 'package:untitled/Screen/Class%20Material%20Screen/class_matrial_screen.dart';
import 'package:untitled/Screen/Class%20Schedule%20Screen/class_schedule_screen.dart';
import 'package:untitled/Screen/Home%20Work%20Screen/home_work_screen.dart';
import 'package:untitled/Screen/Progress%20Reports%20Screen/progress_reports_screen.dart';
import 'package:untitled/Screen/Test%20Preparation%20screen/test_preparation_screen.dart';
import 'package:untitled/Screen/Tution%20Details%20Screen/tution_details_screen.dart';

import '../../Widgets/custom_List_text.dart';
import '../Auth/Login Screen/login_scrren.dart';
import '../Billing Payment Screen/billing_payment_screen.dart';
import '../Notification Screen/notification_screen.dart';
import '../Student Account Screen/student_account_screen.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  Future<void> logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Clear all stored data
    await prefs.clear();

    // Optional SnackBar
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Logout successful")));

    // Navigate to Login & remove all previous screens
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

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
        title: Text(
          "Settings",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26.sp),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 25.h),
            ListTile(
              leading: Consumer<ThemeProvider>(
                builder: (context, provider, child) {
                  return Icon(
                    provider.isDark
                        ? RemixIcons.moon_fill
                        : RemixIcons.sun_fill,
                    size: 30.sp,
                  );
                },
              ),
              trailing: Consumer<ThemeProvider>(
                builder: (context, provider, child) {
                  return Switch(
                    value: provider.isDark,
                    onChanged: (val) {
                      provider.toggleTheme();
                    },
                  );
                },
              ),
              title: Text(
                "Theme Mode",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Student Account",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.manage_accounts_rounded, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentAccountScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Notifications",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Badge(
                label: Text("90",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 10.sp),),

                  child: Icon(Icons.notifications, size: 30.sp)),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NotificationScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Billing & Payments",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.payment_outlined, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BillingPaymentScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Tution Details",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.person, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TutionDetailsScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Class Schedule",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.calendar_month_rounded, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ClassScheduleScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Class Materials",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.edit_note, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ClassMatrialScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Test Preparation",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.transfer_within_a_station, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TestPreparationScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Homework",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.menu_book, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomeWorkScreen()),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Progress Reports",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.insert_chart, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProgressReportsScreen(),
                    ),
                  );
                },
                icon:  Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Attendance Tracking",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.track_changes_outlined, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AttendenceTrackingScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "App Settings",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              leading: Icon(Icons.settings, size: 30.sp),
              trailing: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AppSettingScreen()),
                  );
                },
                icon: Icon(Icons.chevron_right, size: 40.sp),
              ),
              onTap: () {
                // action
              },
            ),
            SizedBox(height: 20.h),
            CustomListText(
              title: Text(
                "Log Out",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              leading: Icon(Icons.logout, size: 30.sp),
              trailing: null,
              onTap: () {
                // action
                logout(context);
              },
            ),
            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }
}
