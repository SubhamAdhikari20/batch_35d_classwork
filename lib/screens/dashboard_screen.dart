import 'package:batch_35d_classwork/screens/area_of_circle_screen.dart';
import 'package:batch_35d_classwork/screens/arithmetic2_screen.dart';
import 'package:batch_35d_classwork/screens/arithmetic_screen.dart';
import 'package:batch_35d_classwork/screens/armstrong_number_screen.dart';
import 'package:batch_35d_classwork/screens/column_screen.dart';
import 'package:batch_35d_classwork/screens/container_screen.dart';
import 'package:batch_35d_classwork/screens/flexible_expanded_screen.dart';
import 'package:batch_35d_classwork/screens/flutter_layout_screen.dart';
import 'package:batch_35d_classwork/screens/image_view_screen.dart';
import 'package:batch_35d_classwork/screens/palindrome_number_screen.dart';
import 'package:batch_35d_classwork/screens/rich_text_screen.dart';
import 'package:batch_35d_classwork/screens/row_screen.dart';
import 'package:batch_35d_classwork/screens/simple_interest_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Operations"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ArithmeticScreen(),
                      ),
                    );
                  },
                  child: Text("Arithmetic Sum", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SimpleInterestScreen(),
                      ),
                    );
                  },
                  child: Text("Simple Interest", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AreaOfCircleScreen(),
                      ),
                    );
                  },
                  child: Text("Area of Circle", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ArmstrongNumberScreen(),
                      ),
                    );
                  },
                  child: Text("Armstrong Number", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PalindromeNumberScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Palindrome Number",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RichTextScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Rich Text",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FlutterLayoutScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Flutter Layout",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ColumnScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Column Layout",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RowScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Row Layout",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Arithmetic2Screen(),
                      ),
                    );
                  },
                  child: Text(
                    "Arithmetic2 Layout",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Arithmetic2Screen(),
                      ),
                    );
                  },
                  child: Text(
                    "Arithmetic2 Layout",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ContainerScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Container Screen",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ImageViewScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Image View Screen",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FlexibleExpandedScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "Flexible Expanded Screen",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
