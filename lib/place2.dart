import 'package:flutter/material.dart';
class Place2 extends StatefulWidget {
  const Place2({super.key});

  @override
  State<Place2> createState() => _Place2State();
}

class _Place2State extends State<Place2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image(image: AssetImage("assets/youtu.png")),
        title: Text("youTube",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        actions: [],

      ),
    );
  }
}
