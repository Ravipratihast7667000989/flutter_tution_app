import 'dart:io';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:printing/printing.dart';
import 'package:untitled/Model/Invoice%20Model/invoice_model.dart';
import 'package:untitled/Services/PDF%20services/invoice_pdf.dart';

class InvoiceProvider extends ChangeNotifier {
  double gstAmount = 0;
  double totalAmount = 0;
  final double gstPercent = 18; // fixed GST %

  final parentController = TextEditingController();
  final courseController = TextEditingController();
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final rollnumberController = TextEditingController();

  // ✅ Dropdown Value (Course)
  String? selectedCourse = "1st";

  void setCourse(String value) {
    selectedCourse = value;
    notifyListeners();
  }

  // Calculate GST
  void calculate(String value) {
    double amount = double.tryParse(value) ?? 0;
    gstAmount = amount * gstPercent / 100;
    totalAmount = amount + gstAmount;
    notifyListeners();
  }

  Future<File> genratePdf() async {
    await Permission.storage.request();

    final model = InvoiceModel(
      course: selectedCourse,
      parent: parentController.text,
      name: nameController.text,
       roll: rollnumberController.text,
      price: double.parse(priceController.text),
      selectedCourse: "Select Course",
    );
    // Genrate invoice number and Save device stroges
    String invoiceDate = DateFormat('dd-MM-yyyy').format(DateTime.now());
    String invoiceTime = DateFormat('hh:mm a').format(DateTime.now());
    final invoiceNo = DateTime.now().millisecondsSinceEpoch.toString();
    final bytes = await InvoicePdf.genrateInvoice(
      model,
      invoiceNo,
      invoiceDate,
      invoiceTime,
      gstAmount,
        totalAmount,
        selectedCourse,
    );
    final file = File('/storage/emulated/0/Download/invoice_$invoiceNo.pdf');
    await file.writeAsBytes(bytes);
    return file;
  }

  // Invoice preview
  Future<void> preview(File file) async {
    await Printing.layoutPdf(onLayout: (_) async => file.readAsBytes());
  }

  // share pdf file
  Future<void> share(File file) async {
    await Printing.sharePdf(
      bytes: await file.readAsBytes(),
      filename: file.path.split('/').last,
    );
  }
}
