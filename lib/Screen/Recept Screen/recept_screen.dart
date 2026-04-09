import 'package:flutter/material.dart';

class ReceptScreen extends StatelessWidget {
  const ReceptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recept Downloads"),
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
          itemBuilder: (contex ,index){
            return Padding(
              padding: const EdgeInsets.only(left: 20,right: 20,top: 5,bottom: 20),
              child: Card(
                child: ListTile(
                  title: Text("Invoice"),
                  leading:Icon(Icons.receipt_long),
                  trailing: IconButton(
                      onPressed: (){},
                      icon: Icon(Icons.download),
                      )

                ),
              ),
            );
          }
      ),
    );
  }
}
