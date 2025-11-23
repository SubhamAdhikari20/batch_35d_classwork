import 'package:flutter/material.dart';

class ColumnScreen extends StatelessWidget {
  const ColumnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Column Screen")),
      body: Center(
        child: Container(
          width: double.infinity,
          height: 300,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.yellow,
            border: Border.all(color: Colors.lightGreen, width: 2.0),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ElevatedButton(onPressed: (){}, child: const Text("Button1")),
                ElevatedButton(onPressed: (){}, child: const Text("Button2")),
                ElevatedButton(onPressed: (){}, child: const Text("Button3")),
                ElevatedButton(onPressed: (){}, child: const Text("Button4")),
                ElevatedButton(onPressed: (){}, child: const Text("Button5")),
                ElevatedButton(onPressed: (){}, child: const Text("Button6")),
                ElevatedButton(onPressed: (){}, child: const Text("Button7")),
                ElevatedButton(onPressed: (){}, child: const Text("Button8")),
                ElevatedButton(onPressed: (){}, child: const Text("Button9")),
                ElevatedButton(onPressed: (){}, child: const Text("Button10")),
                ElevatedButton(onPressed: (){}, child: const Text("Button11")),
                ElevatedButton(onPressed: (){}, child: const Text("Button12")),
                ElevatedButton(onPressed: (){}, child: const Text("Button12")),
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     Icon(Icons.star, size: 50),
                //     Icon(Icons.star, size: 50),
                //   ],
                // ),
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     Icon(Icons.star, size: 50),
                //     Icon(Icons.star, size: 50),
                //     Icon(Icons.star, size: 50),
                //   ],
                // ),
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     Icon(Icons.star, size: 50),
                //     Icon(Icons.star, size: 50),
                //   ],
                // ),
                // Text(
                //   "Thik Xa",
                //   style: TextStyle(color: Colors.lightBlue, fontSize: 20),
                // ),
                // Text(
                //   "Babal Xa",
                //   style: TextStyle(color: Colors.lightBlue, fontSize: 20),
                // ),
                // Text(
                //   "Bekar Xa",
                //   style: TextStyle(color: Colors.lightBlue, fontSize: 20),
                // ),
                // Text(
                //   "Daami Xa",
                //   style: TextStyle(color: Colors.lightBlue, fontSize: 20),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
