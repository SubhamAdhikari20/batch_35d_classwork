import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  // double firstNum = 0;
  // double secondNum = 0;
  // Special global key for form
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstController = TextEditingController(
    text: "100",
  );
  final TextEditingController secondController = TextEditingController(
    text: "100",
  );

  double sum = 0;
  double diff = 0;
  double product = 0;
  double div = 0;

  void add(double num1, double num2) {
    setState(() {
      sum = num1 + num2;
    });
  }

  void subtract(double num1, double num2) {
    setState(() {
      diff = num1 - num2;
    });
  }

  void multiplication(double num1, double num2) {
    setState(() {
      product = num1 * num2;
    });
  }

  void division(double num1, double num2) {
    setState(() {
      div = num1 / num2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Arithmetic"), backgroundColor: Colors.orange),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 10),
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
              SizedBox(height: 15),
              TextFormField(
                controller: secondController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter second number",
                  hintText: "e.g 7",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter second number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      add(
                        double.parse(firstController.text),
                        double.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Sum", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 15),
              Text('Sum: $sum'),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      subtract(
                        double.parse(firstController.text),
                        double.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Subtract", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 15),
              Text('Subtraction: $diff'),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      multiplication(
                        double.parse(firstController.text),
                        double.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Product", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 15),
              Text('Product: $product'),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      division(
                        double.parse(firstController.text),
                        double.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Division", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 15),
              Text('Division: ${div.toStringAsFixed(2)}'),
            ],
          ),
        ),
      ),
    );
  }
}
