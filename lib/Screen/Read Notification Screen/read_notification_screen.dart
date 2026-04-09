import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class ReadNotificationScreen extends StatefulWidget {
  const ReadNotificationScreen({super.key});

  @override
  State<ReadNotificationScreen> createState() => _ReadNotificationScreenState();
}

class _ReadNotificationScreenState extends State<ReadNotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Center(child: Text("Read Notification")),
    );
  }
}
