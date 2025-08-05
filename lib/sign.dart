import 'package:firebase/botnavi.dart';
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
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Bot()));
  }


@override
Widget build(BuildContext context) {
  return Scaffold(appBar: AppBar(title: Text("Singnin",style: TextStyle(color: Colors.cyan),),),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextFormField(controller: ddl,
            decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                        topRight: Radius.circular(15),
                        topLeft: Radius.circular(15)
                    )
                )
            ),),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextFormField(controller:ddl2,decoration: InputDecoration(
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                      topRight: Radius.circular(15),
                      topLeft: Radius.circular(15)
                  )
              )
          ),),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: OutlinedButton(onPressed: ydl, child: Text("Signin",style: TextStyle(fontSize:12,color: Colors.blueAccent),)),
        ),

      ],
    ),

  );
}
}
