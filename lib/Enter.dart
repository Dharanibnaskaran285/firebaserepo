import 'package:firebase/botnavi.dart';
import 'package:firebase/homepg.dart' hide pageone;
import 'package:firebase/sign.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'homepg.dart.';

class Enter extends StatefulWidget {
  const Enter({super.key});
  @override
  State<Enter> createState() => _EnterState();
}
class _EnterState extends State<Enter> {
  bool isSwitched =true;
  TextEditingController ddl=TextEditingController();
  TextEditingController ddl2=TextEditingController();
  String? serverClientId;
  Future<void>ydl()async{
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: ddl.text, password: ddl2.text);
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Bot()));
  }
  final GoogleSignIn  googleSignIn = GoogleSignIn(
    clientId:
    "714667782165-kdg8s7bak1mprfrodq071ac513at9d89.apps.googleusercontent.com",
  );

  Future<User?> signInWithGoogle(BuildContext context) async {
    FirebaseAuth _auth = FirebaseAuth.instance;
    try {
      UserCredential userCredential;
      if (kIsWeb) {
        var googleProvider = GoogleAuthProvider();
        userCredential = await _auth.signInWithPopup(googleProvider);
      } else {
        GoogleSignInAccount googleUser = (await GoogleSignIn().signIn())!;
        final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
        final googleAuthCredential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        userCredential = await _auth.signInWithCredential(googleAuthCredential);
      }
      final user = userCredential.user;
      if (user != null) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder:
            (context)=>pageone()));

      }
    } catch (e) {
      print(e);
    }
  }
  @override
  Widget build(BuildContext context){
    return
       Scaffold(appBar: AppBar(title: Text("LOGIN",style: TextStyle(fontSize: 30,color: Colors.blue),
        ),actions: [

        ],),
        body: Column(
            children: [

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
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
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(controller: ddl2,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                        topRight: Radius.circular(15),
                        topLeft: Radius.circular(15)
                      )
                    )
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: OutlinedButton(onPressed: ydl, child: Text("Login")),
              ),
              OutlinedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Class1()));
              }, child: Text("Signin")),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(onPressed: (){ signInWithGoogle(context);

                }, child: Text("signin with google",style: TextStyle(color: Colors.blueAccent),)),
              )

            ]
        ),
    );
  }
}

