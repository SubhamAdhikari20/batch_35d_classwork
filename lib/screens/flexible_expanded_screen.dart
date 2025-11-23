import 'package:batch_35d_classwork/common/my_snackbar.dart';
import 'package:flutter/material.dart';

class FlexibleExpandedScreen extends StatelessWidget {
  const FlexibleExpandedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flexible Expanded Screen"),
        backgroundColor: Colors.redAccent,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () {
                showMySnackBar(context: context, message: "I am container1");
              },
              child: Container(
                alignment: Alignment.center,
                // width: double.infinity,
                // height: 400,
                decoration: BoxDecoration(color: Colors.yellow),
                child: const Text("Container1", style: TextStyle(fontSize: 20)),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: GestureDetector(
              onTap: () {
                showMySnackBar(
                  context: context,
                  message: "I am container2",
                  color: Colors.red,
                );
              },
              child: Container(
                alignment: Alignment.center,
                // width: double.infinity,
                // height: 300,
                decoration: BoxDecoration(color: Colors.green),
                child: const Text("Container2", style: TextStyle(fontSize: 20)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
