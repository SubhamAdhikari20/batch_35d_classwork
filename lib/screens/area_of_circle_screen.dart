import 'package:flutter/material.dart';
import 'dart:math';

class AreaOfCircleScreen extends StatefulWidget {
  const AreaOfCircleScreen({super.key});

  @override
  State<AreaOfCircleScreen> createState() => _AreaOfCircleScreenState();
}

class _AreaOfCircleScreenState extends State<AreaOfCircleScreen> {
  final _areaOfCircleFormKey = GlobalKey<FormState>();
  final TextEditingController radiusController = TextEditingController();

  double area = 0;
  String result = "";

  void areaOfCircle(double radius) {
    setState(() {
      area = pi * radius * radius;
      result = "The area of circle is: ${area.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area of Ciricle"),
        backgroundColor: Colors.lightGreen,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _areaOfCircleFormKey,
          child: Column(
            children: [
              SizedBox(height: 10),
              TextFormField(
                controller: radiusController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter radius",
                  hintText: "e.g 5",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    borderSide: BorderSide(color: Colors.red),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    borderSide: BorderSide(color: Colors.green),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  final number = double.tryParse(value.trim());
                  if (number == null) {
                    return "Please enter a valid number";
                  }
                  if (number < 0) {
                    return "Radius cannot be negative";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_areaOfCircleFormKey.currentState?.validate() == true) {
                      areaOfCircle(double.parse(radiusController.text));
                    }
                  },
                  child: Text("Calucate", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 15),
              Text(
                result,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
