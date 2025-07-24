import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class pageone extends StatefulWidget {
  const pageone({super.key});

  @override
  State<pageone> createState() => _pageoneState();
}

class _pageoneState extends State<pageone> {
  var user = FirebaseAuth.instance.currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HOME"),),
      body: Column(
        children: [
          Text(user!.email.toString()),
        ],
      ),

    );
  }
}
