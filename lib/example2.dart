import 'package:flutter/material.dart';
class Exp extends StatefulWidget {
  const Exp({super.key});

  @override
  State<Exp> createState() => _ExpState();
}

class _ExpState extends State<Exp> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: MediaQuery.of(context).size.height/4,
              width: MediaQuery.of(context).size.width/3,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("asset/img.png"),fit:
                BoxFit.fill)
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: MediaQuery.of(context).size.height/4,
              width: MediaQuery.of(context).size.width/3,
              decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("asset/img.png"),fit:
                  BoxFit.fill)
              ),
            ),
          ),
        ],
      ),
    );
  }
}
