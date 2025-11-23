import 'package:flutter/material.dart';

class RichTextScreen extends StatefulWidget {
  const RichTextScreen({super.key});

  @override
  State<RichTextScreen> createState() => _RichTextScreenState();
}

class _RichTextScreenState extends State<RichTextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Operations"),
        backgroundColor: Colors.lightBlue,
      ),
      body: RichText(
        text: TextSpan(
          text: "H",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
            fontSize: 40,
          ),
          children: <TextSpan>[
            TextSpan(
              text: "ello ",
              style: TextStyle(
                fontWeight: FontWeight.normal,
                color: Colors.black,
                fontSize: 40,
              ),
            ),
            TextSpan(
              text: "bold ",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.yellow,
                fontSize: 40,
              ),
            ),
            TextSpan(
              text: "world",
              style: TextStyle(fontWeight: FontWeight.normal, color: Colors.black, fontSize: 40),
            ),
          ],
        ),
      ),
    );
  }
}
