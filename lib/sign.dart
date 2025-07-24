import 'package:firebase/homepg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class Class1 extends StatefulWidget {
  const Class1({super.key});

  @override
  State<Class1> createState() => _Class1State();
}

class _Class1State extends State<Class1> {

  TextEditingController ddl=TextEditingController();
  TextEditingController ddl2=TextEditingController();


  Future<void>ydl()async{
    await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: ddl.text, password: ddl2.text);
    Navigator.push(context, MaterialPageRoute(builder: (context)=>pageone()));
  }


@override
Widget build(BuildContext context) {
  return Scaffold(appBar: AppBar(title: Text("Singnin"),),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextFormField(controller: ddl,),
        ),
        TextFormField(controller:ddl2,),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: OutlinedButton(onPressed: ydl, child: Text("Signin")),
        ),

      ],
    ),

  );
}
}
