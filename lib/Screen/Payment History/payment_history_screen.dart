import 'package:flutter/material.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Payment History"),
        leading: IconButton(
          onPressed: () {
            // action
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios, size: 26),
        ),
      ),
      body: ListView.builder(
        itemCount: 10,
          itemBuilder: (context ,index){
            return Card(
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text("Ravi Kumar"),
                subtitle: Text("\u20B9 350"),
                trailing: Text("Paid",style: TextStyle(color: Colors.green),),
                
              ),
            );
          }
      ),
    );
  }
}
