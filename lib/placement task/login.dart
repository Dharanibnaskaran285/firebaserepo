import 'dart:ui';
import 'package:firebase/botnavi.dart';
import 'package:firebase/placement%20task/friday.dart';
import 'package:flutter/material.dart';

import 'bottom.dart';
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {


  final ghoost = GlobalKey<FormState>();
  bool the = false;
  bool sev=true;
  TextEditingController ctrl1 = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();
  cop(){
    setState(() {
      ctrl1.text.isNotEmpty && ctrl2.text.isNotEmpty ? the = true : the = false;
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/nar.png"), fit: BoxFit.fill),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    height: 350, width: 300,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(),
                      image: DecorationImage
                        (image: AssetImage("assets/frd.png"), fit: BoxFit.fill),

                    ),
                    child: ClipRRect(

                        child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                            child: Form(
                                key: ghoost,
                                child: Column(
                                    children: [
                                      SizedBox(
                                        height: 100,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: TextFormField(
                                          controller: ctrl1,
                                          onChanged: (i){
                                            cop();
                                          } ,
                                          validator: (input){
                                            if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                                            {
                                              return "PLs enter valid mail";

                                            }
                                            return null;
                                          },
                                          decoration:InputDecoration(
                                            prefixIcon: Icon(Icons.mail,color: Colors.black,),
                                            hintText: ("enter your mail"),
                                            hintStyle: TextStyle(color: Colors.black),
                                            border: OutlineInputBorder(),
                                          ),
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: TextFormField(
                                          controller: ctrl2,
                                          onChanged: (i){
                                            cop();
                                          },
                                          validator: (input){
                                            if (!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(input!))
                                            {
                                              return "please enter valid password";
                                            }
                                          return null;
                                          },
                                          obscureText: !sev,
                                          decoration: InputDecoration(
                                            prefixIcon: Icon(Icons.password,color: Colors.black,),
                                            suffixIcon: IconButton(onPressed: (){setState(() {
                                              sev=!sev;
                                            });
                                            },icon: Icon(sev? Icons.visibility: Icons.visibility_off),color: Colors.black,),
                                            hintText: "enter password",
                                            hintStyle: TextStyle(
                                              color: Colors.black
                                            ),
                                            border: OutlineInputBorder(),
                                          ),
                                          style: TextStyle(color: Colors.black),
                                        ),
                                      ),
                                      Visibility(
                                          visible: the,
                                          child: ElevatedButton(onPressed: (){
                                            if(ghoost.currentState!.validate()){
                                              Navigator.push(
                                                  context, MaterialPageRoute(builder: (context)=>Botnnn()));

                                            }

                                          }, child: Text("login"), )),
                                    ]
                                )
                            )
                        )
                    )
                ),
              ],
            )

        )
    );
  }


}