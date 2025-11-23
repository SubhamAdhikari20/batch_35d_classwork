import 'package:flutter/material.dart';

class FlutterLayoutScreen extends StatelessWidget {
  const FlutterLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Layout Screen"),
        backgroundColor: Colors.lightGreen,
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 110,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.lightGreen,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Icon(Icons.call, color: Colors.lightGreen, size: 40),
                  Container(
                    decoration: const BoxDecoration(color: Colors.white),
                    child: Text(
                      "CALL",
                      style: TextStyle(color: Colors.lightGreen, fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.telegram, color: Colors.lightGreen, size: 40),
                  Container(
                    decoration: const BoxDecoration(color: Colors.white),
                    child: Text(
                      "ROUTE",
                      style: TextStyle(color: Colors.lightGreen, fontSize: 20),
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.share, color: Colors.lightGreen, size: 40),
                  Container(
                    decoration: const BoxDecoration(color: Colors.white),
                    child: Text(
                      "SHARE",
                      style: TextStyle(color: Colors.lightGreen, fontSize: 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
