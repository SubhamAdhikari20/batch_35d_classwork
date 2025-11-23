import 'package:flutter/material.dart';

class ImageViewScreen extends StatelessWidget {
  const ImageViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image View Screen"),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: SizedBox(
        height: MediaQuery.of(context).size.height * .5,
        width: MediaQuery.of(context).size.height * .5,
        child: Image.network(
          "https://images.unsplash.com/photo-1744793633811-88cb1d5993f4?q=80&w=986&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          fit: BoxFit.fill
        ),
      ),
      // child: SingleChildScrollView(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       Image.asset("assets/images/ai_recommendations.jpg"),
      //       Image.asset("assets/images/bid_bg1.jpg"),
      //       Image.network("https://images.unsplash.com/photo-1744793633811-88cb1d5993f4?q=80&w=986&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
      //     ],
      //   ),
      // ),
    );
  }
}
