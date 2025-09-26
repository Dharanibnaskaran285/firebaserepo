import 'package:firebase/Add.dart';
import 'package:firebase/Firstsrn.dart';
import 'package:firebase/homepg.dart';
import 'package:firebase/placement%20task/login.dart';
import 'package:firebase/placement%20task/profile.dart';
import 'package:flutter/material.dart';

import 'image.dart';
import 'list.dart';
class Botnnn extends StatefulWidget {
  const Botnnn({super.key});

  @override
  State<Botnnn> createState() => _BotnnnState();
}

class _BotnnnState extends State<Botnnn> {
  int _index = 0;

  final bnp = [
    listex(),
    Netimg(),
    pdf(),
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
          BottomNavigationBarItem(icon: Icon(Icons.image,color: Colors.black,),label: "setting"),
          BottomNavigationBarItem(icon: Icon(Icons.person,color: Colors.black,),label: "setting"),
        ],
        currentIndex: _index,
        onTap: tap,
      ),

    );
  }
}
