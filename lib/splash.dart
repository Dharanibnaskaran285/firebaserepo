import 'package:firebase/Enter.dart';
import 'package:firebase/botnavi.dart';
import 'package:firebase/homepg.dart';
import 'package:firebase/sign.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class Spp extends StatefulWidget {
  const Spp({super.key});

  @override

  State<Spp> createState() => _SppState();
}

class _SppState extends State<Spp> {
  var user=FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    Future.delayed(Duration(seconds: 2),(){
      if(user!=null)
      {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Bot()));
      }else
      {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Enter()));
      }

    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(child: CircularProgressIndicator()) ,
    );
  }
}
