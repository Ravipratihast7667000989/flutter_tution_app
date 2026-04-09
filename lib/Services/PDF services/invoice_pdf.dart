import 'dart:math';
import 'dart:typed_data';
import 'package:barcode/barcode.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:untitled/Model/Invoice%20Model/invoice_model.dart';

// download pdf function
// import 'package:url_launcher/url_launcher.dart';
//
// Future<void> downloadPdf(String id) async {
//   final url = "http://10.88.176.250:5000/api/download-pdf/$id";
//   await launchUrl(Uri.parse(url));
// }
String? selectedCourse;
class InvoicePdf {

  static Future<Uint8List> genrateInvoice(
    InvoiceModel model,
    String invoiceno,
    String invoiceDate,
    String invoiceTime,
    gstAmount,
    totalAmount,
      selectedCourse
  ) async {
    final pdf = pw.Document();
    final logo = pw.MemoryImage(
      (await rootBundle.load("assets/logo.jpg")).buffer.asUint8List(),
    );
    final random = Random();
    int randomNumber = random.nextInt(7670001);
    final barcodeSvg = Barcode.code128().toSvg(invoiceno);
    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Padding(
              padding: pw.EdgeInsets.only(left: 30.sp),
              child: pw.Text(
                "SMART TUITION CENTER",
                textAlign: pw.TextAlign.center,
                style: pw.TextStyle(
                  fontSize: 32,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.Divider(),
            pw.Text("Date : $invoiceDate"),
            pw.Text("Time : $invoiceTime"),
            pw.Row(
              // mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
              children: [
                pw.SizedBox(height: 50.h),
                pw.Image(logo, height: 50),
                pw.Spacer(),
                pw.Text(
                  "Invoice No : $randomNumber",
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ],
            ),
            pw.SizedBox(height: 10.h),
            pw.SvgImage(svg: barcodeSvg, height: 80.h),
            pw.Divider(),
            pw.Text("Student ID      : 233334"),
            pw.Text("Student Name    : ${model.roll}"),
            pw.Text("Student Roll No : ${model.name}"),
            pw.Text("Parent's Name   : ${model.parent}"),
            // pw.Text("Course : ${model.course}"),
            pw.Text("Course          : ${selectedCourse ?? "Not Selected"}"),
            pw.SizedBox(height: 20.h),
            pw.Table(
              defaultVerticalAlignment: pw.TableCellVerticalAlignment.middle,

              tableWidth: pw.TableWidth.max,
              border: pw.TableBorder(
                top: pw.BorderSide.none,
                bottom: pw.BorderSide.none,
                left: pw.BorderSide.none,
              ),

              columnWidths: {
                0: pw.FixedColumnWidth(60),
                1: pw.FixedColumnWidth(40),
              },
              children: [
                pw.TableRow(
                  decoration: pw.BoxDecoration(color: PdfColors.grey300),
                  children: [
                    pw.Text(
                      "Particular",
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    pw.Text(
                      "Amount",
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    // pw.Text("Particular",textAlign: pw.TextAlign.center,style: pw.TextStyle(fontWeight: pw.FontWeight.bold,fontSize: 16)),
                  ],
                ),

                pw.TableRow(
                  children: [
                    pw.Text("Tution Fees", textAlign: pw.TextAlign.center),
                    pw.Text('${model.price}', textAlign: pw.TextAlign.center),
                    pw.SizedBox(height: 40.h),
                  ],
                ),

                pw.TableRow(
                  children: [
                    pw.Text("GST (18%)", textAlign: pw.TextAlign.center),
                    // pw.Text("Ravi kumar"),
                    pw.Text(
                      '${gstAmount.toStringAsFixed(2)}',
                      textAlign: pw.TextAlign.center,
                    ),
                  ],
                ),
              ],
            ),

            pw.SizedBox(height: 30.h),
            pw.Divider(height: 3, thickness: 1),
            pw.Divider(height: 3, thickness: 1),
            pw.SizedBox(height: 10.h),
            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text(
                "Total Amount : ${totalAmount.toStringAsFixed(2)}",
                style: pw.TextStyle(
                  fontSize: 16.sp,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 40.h),
            pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text(
                "Authorized Signature",
                style: pw.TextStyle(
                  fontSize: 16.sp,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.SizedBox(height: 10.h),
            pw.Text(
              "Payment Information",
              style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold,),
            ),
            pw.Divider(thickness: 0.01),
            pw.Text(
              "A tuition fee invoice needs clear payment instructions, including accepted methods (UPI, card, bank transfer), bank details/UPI ID, the specific amount due, student details (name, ID, class), due date",
            ),

          ],
        ),
      ),
    );
    return pdf.save();
  }
}
