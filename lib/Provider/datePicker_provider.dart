import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatepickerProvider extends ChangeNotifier{
  DateTime? selectedDate;

  final dateController =TextEditingController();
  // pick Date

Future<void> pickDate(BuildContext contex) async{
  final date =await showDatePicker(
      context: contex,
      initialDate: DateTime.now(),
      firstDate: DateTime(1980),
      lastDate: DateTime(3020),
  );
  if(date != null){
    selectedDate = date;
    dateController.text=DateFormat('dd-MM-yyyy').format(date);
    notifyListeners();
  }
}
}