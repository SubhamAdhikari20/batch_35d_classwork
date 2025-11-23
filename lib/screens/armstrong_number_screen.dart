import 'package:flutter/material.dart';

class ArmstrongNumberScreen extends StatefulWidget {
  const ArmstrongNumberScreen({super.key});

  @override
  State<ArmstrongNumberScreen> createState() => _ArmstrongNumberScreenState();
}

class _ArmstrongNumberScreenState extends State<ArmstrongNumberScreen> {
  final _armstrongFormKey = GlobalKey<FormState>();
  final TextEditingController _numController = TextEditingController(
    text: "153",
  );

  String result = "";

  // Function to check whether a number is armstrong or not.
  void checkArmstrongNumber(int number) {
    int originalNum = number;
    int sum = 0;
    int digits = number.toString().length;

    while (number > 0) {
      int digit = number % 10;
      sum += power(base: digit, exponent: digits);
      number ~/= 10;
    }

    setState(() {
      if (sum == originalNum) {
        result = "$originalNum is an Armstrong number.";
      } else {
        result = "$originalNum is not an Armstrong number.";
      }
    });
  }

  int power({required int base, required int exponent}) {
    int result = 1;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Armstrong Number"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _armstrongFormKey,
          child: Column(
            children: [
              SizedBox(height: 10),
              TextFormField(
                controller: _numController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter a number",
                  hintText: "e.g 153",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  final number = int.tryParse(value.trim());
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
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_armstrongFormKey.currentState?.validate() == true) {
                      checkArmstrongNumber(int.parse(_numController.text));
                    }
                  },
                  child: Text("Check", style: TextStyle(fontSize: 20)),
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
