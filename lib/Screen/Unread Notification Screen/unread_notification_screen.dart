import 'package:flutter/material.dart';

class UnreadNotificationScreen extends StatefulWidget {
  const UnreadNotificationScreen({super.key});

  @override
  State<UnreadNotificationScreen> createState() => _UnreadNotificationScreenState();
}

class _UnreadNotificationScreenState extends State<UnreadNotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(child: Text("Unread Notification")),
    );
  }
}
