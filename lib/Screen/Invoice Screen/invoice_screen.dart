import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:untitled/Provider/invoice_provider.dart';

import '../../Widgets/custom_button.dart';
import '../../Widgets/custom_input_field.dart';

class InvoiceScreen extends StatefulWidget {

  const InvoiceScreen({super.key});

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  String selectedValue = "1st";
  // List<String> items = ["1st", "2nd", "3rd","4th", "2nd", "3rd"];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<InvoiceProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Genrate Invoice"),
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26),
        ),
      ),
      body: Consumer<InvoiceProvider>(
          builder: (context,provider,child){
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20.h,),
                    // Container(
                    //   height: 200.h,
                    //   width: MediaQuery.of(context).size.width,
                    //   decoration: BoxDecoration(
                    //     image: DecorationImage(
                    //       fit: BoxFit.fill,
                    //         filterQuality: FilterQuality.high,
                    //         image: AssetImage("assets/student.jpg",)
                    //     ),
                    //   ),
                    // ),
                    CustomInputField(
                      controller: provider.rollnumberController,
                      readOnly: false,
                      obscureText: false,
                      label: 'Student Name',
                      keyboardType: TextInputType.name,
                    ),
                    SizedBox(height: 20.h,),
                    CustomInputField(
                      controller: provider.nameController,
                      readOnly: false,
                      obscureText: false,
                      label: 'Student Roll Number',
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 20.h,),
                    CustomInputField(
                      onChanged: provider.calculate,
                      controller: provider.parentController,
                      readOnly: false,
                      obscureText: false,
                      label: 'Enter Parent',
                      keyboardType: TextInputType.name,
                    ),
                    SizedBox(height: 20.h,),
                    DropdownButtonFormField<String>(
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: "Select Course",
                        border: OutlineInputBorder(),
                      ),

                      value: provider.selectedCourse,

                      items: [
                        "1st", "2nd", "3rd", "4th",
                        "5th", "6th", "7th", "8th",
                        "9th", "10th", "11th", "12th",
                        "Computer Course"
                      ].map((course) {
                        return DropdownMenuItem(
                          value: course,
                          child: Text(course),
                        );
                      }).toList(),

                      onChanged: (value) {
                        provider.setCourse(value!);
                      },
                    ),
                    // DropdownButtonFormField<String>(
                    //   isExpanded: true,
                    //   icon: Icon(Icons.arrow_drop_down),
                    //   decoration: InputDecoration(
                    //     contentPadding: EdgeInsets.symmetric(
                    //       horizontal: 15,
                    //       vertical: 18,
                    //     ),
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(12),
                    //       borderSide: BorderSide(color: Colors.grey, width: 1.5),
                    //     ),
                    //     focusedBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(10),
                    //     ),
                    //     labelText: "Select Status",
                    //   ),
                    //   value: selectedValue,
                    //   items: ["1st", "2nd", "3rd","4th", "5th", "6th","7th","8th","9th","10th","11th","12th","Computer course"]
                    //       .map(
                    //         (status) => DropdownMenuItem(
                    //       value: status,
                    //       child: Text(
                    //         status,
                    //       ),
                    //     ),
                    //   )
                    //       .toList(),
                    //   onChanged: (value) {
                    //     setState(() {
                    //       selectedValue = value!;
                    //     });
                    //   },
                    // ),
                    SizedBox(height: 20.h,),
                    CustomInputField(
                      onChanged: provider.calculate,
                      controller: provider.priceController,
                      readOnly: false,
                      obscureText: false,
                      label: 'Enter Amount',
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 20.h,),
                    CustomButton(
                      color: Colors.red,
                      child: Text("Save Recept",style: TextStyle(color: Colors.white),),
                      onTap: ()async{
                        final file = await provider.genratePdf();
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Saved Invoice : ${file.path}"))
                        );
                      },
                    ),
                    SizedBox(height: 20,),
                    CustomButton(
                      color: Colors.blue,
                      child: Text("Print Recept",style: TextStyle(color: Colors.white),),
                      onTap: ()async{
                        final file = await provider.genratePdf();
                        provider.preview(file);
                      },
                    ),
                    SizedBox(height: 20,),
                    CustomButton(
                      color: Colors.green,
                      child: Text('Share Recept',style: TextStyle(color: Colors.white),),
                      onTap: ()async{
                        final file = await provider.genratePdf();
                        provider.share(file);
                      },
                    ),

                  ],

                ),
              ),
            );
          }
      ),
    );
  }
}
