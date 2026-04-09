import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInputField extends StatelessWidget {
  final String label;
  Widget? prefixIcon;
  TextInputType? keyboardType;
  bool obscureText = false;
  Widget? suffixIcon;
  String? hintText;
  bool readOnly = false;
  String? initialValue;
  TextEditingController? controller;
  void Function(String)? onChanged;
  CustomInputField({super.key ,this.onChanged, this.controller,this.initialValue, required this.readOnly,this.hintText,this.suffixIcon,this.prefixIcon,required this.obscureText, required this.label,required this.keyboardType});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: onChanged,
      controller: controller,
      initialValue: initialValue,
      keyboardType: keyboardType,
      readOnly: readOnly,
      obscureText:obscureText,
      decoration: InputDecoration(
        prefixIcon:prefixIcon ,
          suffixIcon: suffixIcon,
          label: Text(label),
          hintText: hintText,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),

          )
      ),
    );
  }
}
