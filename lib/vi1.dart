import 'package:flutter/material.dart';
class Vi1 extends StatefulWidget {
  const Vi1({super.key});

  @override
  State<Vi1> createState() => _Vi1State();
}

class _Vi1State extends State<Vi1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 500,
                  width: 300,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/mv1.png"),fit: BoxFit.fill),
                      borderRadius: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10)
                      )
                  ),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children:[ Row(

                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 30,
                              width: 110,
                              decoration: BoxDecoration(
                                color: Colors.white,
                              ),
                              child: Center(child: Text("PLAY",style: TextStyle(fontSize: 25,color: Colors.black),)),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                                height: 30,
                                width: 110,
                                decoration: BoxDecoration(
                                  color: Colors.white70,
                                ),
                                child: Center(child: Text("+ MY List",style: TextStyle(fontSize: 25,color: Colors.black),))
                            ),
                          ),

                        ],

                      ),]
                  ),

                ),
              ),
            ),

              Align(
                alignment: Alignment.centerLeft,
                  child: Text("FUNNY",style: TextStyle(fontWeight:FontWeight.bold,color: Colors.yellow),)),
    Column(
    children: [
    SizedBox(height: 100,
    child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 22,
    itemBuilder: (BuildContext,index){
    return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
    height: 80,
    width: 100,
    decoration: BoxDecoration(
    image: DecorationImage
    (image: AssetImage("assets/nah.png"),fit: BoxFit.fill),
    ),

    ),
    );
    }
    ),
    ),

    Align(
      alignment: Alignment.centerLeft,
        child: Row(
          children: [
            Text("Continue watching for",style: TextStyle(fontSize: 21,color: Colors.orange),),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.emoji_emotions_outlined),
            ),
          ],
        )),

    Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
        height: 160,
        width: 100,
        decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage("assets/wd.png"),fit: BoxFit.fill)
        ),
        ),
      ),
    ),
   Row(
     children: [

       Padding(
         padding: const EdgeInsets.all(8.0),
         child: Icon(Icons.play_circle_outline_outlined),
       ),
     Padding(
       padding: const EdgeInsets.all(8.0),
       child: Icon(Icons.info_outlined),
     ),
     Padding(
       padding: const EdgeInsets.all(8.0),
       child: Icon(Icons.more_vert),
     ),
    ]
   ),
    Divider(),
    Align(
      alignment: Alignment.centerLeft,
        child: Text("Only on netflix",style: TextStyle(fontSize: 23,color: Colors.pinkAccent),)),

    SizedBox(height: 150,
    child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 20,
    itemBuilder: (BuildContext,index){
    return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
    height: 60,
    width: 100,
    decoration: BoxDecoration(
    image: DecorationImage
    (image: AssetImage("assets/yr.png"),fit: BoxFit.fill),

    ),

    ),
    );
    }
    ),
    ),
      Align(
        alignment: Alignment.centerLeft,

          child: Text("Today's Top picks For You",style: TextStyle(fontSize: 21,color: Colors.blueAccent),)),
      SizedBox(height: 250,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 20,
            itemBuilder: (BuildContext,index){
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 250,
                  width: 150,
                  decoration: BoxDecoration(
                    image: DecorationImage
                      (image: AssetImage("assets/mv2.png"),fit: BoxFit.fill),
                  ),

                ),
              );
            }
        ),
      ),
      Text("Countinue Watching for Devil's Space",style: TextStyle(fontSize: 25,color: Colors.lightGreen),),
      SizedBox(height: 150,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 20,
            itemBuilder: (BuildContext,index){
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 60,
                  width: 100,
                  decoration: BoxDecoration(
                    image: DecorationImage
                      (image: AssetImage("assets/mv3.png"),fit: BoxFit.fill),

                  ),

                ),
              );
            }
        ),
      ),


    ],
    )
    ]
      ),
    )
    );
  }
}


// appBar: AppBar(
// leading: Image(image: AssetImage("assets/net.png")),
// actions: [
// Padding(
// padding: const EdgeInsets.all(8.0),
// child: Icon(Icons.arrow_downward_rounded),
// ),
// Icon(Icons.search)
// ],
//
// ),