
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Widgets/Custom_Tabbar_color.dart';
import '../Read Notification Screen/read_notification_screen.dart';
import '../Unread Notification Screen/unread_notification_screen.dart';

class NotificationScreen extends StatefulWidget {
  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      animationDuration: Duration(milliseconds: 1000), // Smooth speed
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
        title: Text("Notification"),
        bottom: TabBar(
          controller: _tabController,
          indicatorSize: TabBarIndicatorSize.label,
          indicatorColor: Colors.blue,
          indicatorWeight: 1,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.red,
          tabs: [
            Tab(text: "Read"),
            Tab(text: "Unread"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: BouncingScrollPhysics(
          parent: ScrollPhysics(),
        ), // Extra smooth swipe
        children: [
          ReadNotificationScreen(),
          UnreadNotificationScreen()
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
