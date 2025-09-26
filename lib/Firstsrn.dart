
import 'package:firebase/screen1.dart';
import 'package:flutter/material.dart';

import 'netflix.dart';


class Profile extends StatefulWidget {
  const Profile({super.key});
  @override
  State<Profile> createState() =>_ProfileState();
}
class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 520,
              width: 400,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/mny.png"),fit: BoxFit.fill),

              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap:(){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Netfll()));
                        } ,
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/avd.png"),fit: BoxFit.fill),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(),
                          ),
                        ),
                      ),
                    ),
                    Text("Devil's space"),
                  ],
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Netfll()));
                        },
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/chil.png"),fit: BoxFit.fill),
                            borderRadius: BorderRadius.circular(9),
                            border: Border.all(),
                          ),
                        ),
                      ),
                    ),
                    Text("children"),
                  ],
                ),
              ],
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Netfll()));
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage("assets/pls4.png"),fit: BoxFit.fill),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(),
                      ),
                    ),
                  ),
                ),
                Text("Add"),
              ],
            )
          ],
        ),
      ),    );
  }
}
