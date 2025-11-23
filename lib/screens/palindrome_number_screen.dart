import 'package:flutter/material.dart';

class PalindromeNumberScreen extends StatefulWidget {
  const PalindromeNumberScreen({super.key});

  @override
  State<PalindromeNumberScreen> createState() => _PalindromeNumberScreenState();
}

class _PalindromeNumberScreenState extends State<PalindromeNumberScreen> {
  final _palindromeFormKey = GlobalKey<FormState>();

  final TextEditingController numController = TextEditingController(
    text: "1221",
  );

  String result = "";

  void checkNumberPalindrome(int number) {
    int originalNum = number;
    int reversedNum = 0;

    // Reversing a number
    while (number > 0) {
      int digit = number % 10;
      reversedNum = (reversedNum * 10) + digit;
      number ~/= 10;
    }

    setState(() {
      if (originalNum == reversedNum) {
        result = "The number $originalNum is a palindrome.";
      } else {
        result = "The number $originalNum is not a palindrome.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Palindrome Number"),
        backgroundColor: Colors.cyanAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Form(
          key: _palindromeFormKey,
          child: Column(
            children: [
              SizedBox(height: 10),
              TextFormField(
                controller: numController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter a number",
                  hintText: "e.g 1221",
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
                    if (_palindromeFormKey.currentState?.validate() == true) {
                      checkNumberPalindrome(int.parse(numController.text));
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
