import 'package:flutter/material.dart';

class ContainerScreen extends StatelessWidget {
  const ContainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Container Screen"),
        backgroundColor: Colors.lightGreen,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        alignment: Alignment.centerRight,
        child: const Text("Hello World", style: TextStyle(fontSize: 20),),
      ),
      // body: Center(
      //   child: Container(
      //     width: 200,
      //     height: 200,
      //     alignment: Alignment.center,
      //     decoration: BoxDecoration(
      //       shape: BoxShape.circle,
      //       color: Colors.yellow,
      //       border: Border.all(color: Colors.red, width: 2),
      //       // borderRadius: BorderRadius.circular(10),
      //     ),
      //     child: const Text("Hello World", style: TextStyle(fontSize: 20),),
      //   ),
      // ),
    );
  }
}
