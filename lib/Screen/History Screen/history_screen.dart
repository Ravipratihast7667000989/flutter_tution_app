import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Payment Due Date"),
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
          itemBuilder: (context, index){
            return Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,top: 10,bottom: 10),
              child: Card(
                child: ListTile(
                  subtitle: Text('Payment Date :10/02/2026',style: TextStyle(color: Colors.red),),
                  title: Text("Ravi Kumar"),
                  leading: Icon(Icons.person,size: 20,color: Colors.grey,),
                  // trailing:  Text("Paid",style: TextStyle(color: Colors.green),)

                ),
              ),
            );
          }
      ),
    );
  }
}
