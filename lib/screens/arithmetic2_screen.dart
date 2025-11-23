import 'package:flutter/material.dart';

class Arithmetic2Screen extends StatefulWidget {
  const Arithmetic2Screen({super.key});

  @override
  State<Arithmetic2Screen> createState() => _Arithmetic2ScreenState();
}

class _Arithmetic2ScreenState extends State<Arithmetic2Screen> {
  final _arithmetic2FormKey = GlobalKey<FormState>();

  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  int result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Arithmetic Screen")),
      body: Container(
        width: double.infinity,
        // height: 300,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.yellow,
          border: Border.all(color: Colors.lightGreen, width: 2.0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Form(
          key: _arithmetic2FormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: firstController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter first number",
                  hintText: "e.g 5",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter first number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: firstController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter second number",
                  hintText: "e.g 5",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter second number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              Column(
                children: [
                  RadioListTile(title: Text("Add"), value: "add"),
                  RadioListTile(title: Text("Subtract"), value: "sub"),
                  RadioListTile(title: Text("Multiply"), value: "product"),
                  RadioListTile(title: Text("Division"), value: "div"),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: () {}, child: const Text("Button1")),
              SizedBox(height: 20),
              Text("Result: $result"),
            ],
          ),
        ),
      ),
    );
  }
}
