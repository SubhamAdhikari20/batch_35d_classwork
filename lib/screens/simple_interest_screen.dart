import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  final _simpleInterestFormKey = GlobalKey<FormState>();
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  String result = "";
  double si = 0;

  void simpleInterest(double principal, double rate, double time) {
    setState(() {
      si = (principal * rate * time) / 100;
      result = "The simple interest is: ${si.toStringAsFixed(2)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Interest"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _simpleInterestFormKey,
          child: Column(
            children: [
              SizedBox(height: 10),
              TextFormField(
                controller: principalController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter principal",
                  hintText: "e.g 5",
                  border: OutlineInputBorder(),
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
                    return "Number cannot be negative";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: rateController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter rate in %",
                  hintText: "e.g 5",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  final number = double.tryParse(value.trim());
                  if (number == null) {
                    return "Please enter a valid rate";
                  }
                  if (number < 0) {
                    return "Rate cannot be negative";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: timeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter time in years",
                  hintText: "e.g 5",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  final number = double.tryParse(value.trim());
                  if (number == null) {
                    return "Please enter a valid year";
                  }
                  if (number < 0) {
                    return "Year cannot be negative";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_simpleInterestFormKey.currentState?.validate() ==
                        true) {
                      simpleInterest(
                        double.parse(principalController.text),
                        double.parse(rateController.text),
                        double.parse(timeController.text),
                      );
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
