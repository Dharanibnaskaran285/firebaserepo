import 'package:firebase/Add.dart';
import 'package:firebase/homepg.dart';
import 'package:flutter/material.dart';
class Bot extends StatefulWidget {
  const Bot({super.key});

  @override
  State<Bot> createState() => _BotState();
}

class _BotState extends State<Bot> {
  int _index = 0;

  final bnp = [
    pageone(),
    Add(),
  ];
  void tap(index)
  {
    setState(() {
      _index = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

    body: bnp[_index],
    bottomNavigationBar: BottomNavigationBar(
    items: [
    BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.black,),label: "Home",),
    BottomNavigationBarItem(icon: Icon(Icons.settings,color: Colors.black,),label: "setting"),
    ],
    currentIndex: _index,
    onTap: tap,
    ),

    );
  }
}
