import 'package:flutter/material.dart';
class Pagethree extends StatefulWidget {
  const Pagethree({super.key});

  @override
  State<Pagethree> createState() => _PagethreeState();
}

class _PagethreeState extends State<Pagethree> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       title: Text("NEW & HOT",style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.download_rounded),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.search),
    ),
  ]
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 400,
                width: 350,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage("assets/mny.png"),fit: BoxFit.fill
                  )
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container( height: 400,
                width: 350,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/mv1.png"),fit: BoxFit.fill
                    ),
                ),
                ),),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container( height: 400,
                width: 350,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/mv2.png"),fit: BoxFit.fill
                    )
                ),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container( height: 400,
                width: 350,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/mv3.png"),fit: BoxFit.fill
                    )
                ),),
            )
          ],
        ),
      ),
    );
  }
}
