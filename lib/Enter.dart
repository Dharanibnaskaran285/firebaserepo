import 'package:firebase/homepg.dart' hide pageone;
import 'package:firebase/sign.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'homepg.dart.';

class Enter extends StatefulWidget {
  const Enter({super.key});

  @override
  State<Enter> createState() => _EnterState();
}

class _EnterState extends State<Enter> {
  TextEditingController ddl=TextEditingController();
  TextEditingController ddl2=TextEditingController();

  Future<void>ydl()async{
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: ddl.text, password: ddl2.text);
    Navigator.push(context, MaterialPageRoute(builder: (context)=>pageone()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("LOGIN"),),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(controller: ddl,),
          ),
          TextFormField(controller: ddl2,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: OutlinedButton(onPressed: ydl, child: Text("Login")),
          ),
          OutlinedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Class1()));
          }, child: Text("Signin"))
        ]
      ),

    );
  }
}
