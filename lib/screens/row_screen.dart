import 'package:flutter/material.dart';

class RowScreen extends StatelessWidget {
  const RowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Row Layout")),
      body: Center(
        child: Container(
          width: 500,
          height: 300,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.lightGreen, width: 2.0),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Thik Xa",
                style: TextStyle(color: Colors.lightBlue, fontSize: 20),
              ),
              Text(
                "Babal Xa",
                style: TextStyle(color: Colors.lightBlue, fontSize: 20),
              ),
              Text(
                "Bekar Xa",
                style: TextStyle(color: Colors.lightBlue, fontSize: 20),
              ),
              Text(
                "Daami Xa",
                style: TextStyle(color: Colors.lightBlue, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
