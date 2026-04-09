
import 'package:flutter/material.dart';

Widget buildPage(Color color, String text) {
  return AnimatedContainer(
    duration: Duration(milliseconds: 500),
    curve: Curves.easeInOut,
    color: color,
    child: Center(
      child: Text(
        text,
        style: TextStyle(fontSize: 24, color: Colors.white),
      ),
    ),
  );
}
