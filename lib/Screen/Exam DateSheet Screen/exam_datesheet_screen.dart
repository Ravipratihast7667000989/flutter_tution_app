import 'package:flutter/material.dart';

class ExamDatesheetScreen extends StatelessWidget {
  const ExamDatesheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Exam DateShhet"),
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26),
        ),
      ),


    );
  }
}
