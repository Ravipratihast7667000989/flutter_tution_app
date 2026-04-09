import 'package:flutter/material.dart';

class CustomListText extends StatelessWidget {
  Widget? leading;
  Widget? trailing;
  Widget? title;
  void Function()? onTap;
   CustomListText({super.key , required this.title,required this.leading,required this.trailing,this.onTap});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onTap,
      child: ListTile(
        leading: leading,
        trailing: trailing,
        title: title
      ),
    );
  }
}
