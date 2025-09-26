import 'package:flutter/material.dart';
class Netfll extends StatefulWidget {
  const Netfll({super.key});

  @override
  State<Netfll> createState() => _NetfllState();
}

class _NetfllState extends State<Netfll> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return[
          SliverAppBar(
            automaticallyImplyLeading: true,
            snap: false,
            pinned: true,
            leading: Image(image: AssetImage("assets/net.png")),
            flexibleSpace: FlexibleSpaceBar(

              title: Text("Home"),

            ),
            actions: [
             Padding(
              padding: const EdgeInsets.all(8.0), child: Icon(Icons.arrow_downward_rounded),
                ),
                Icon(Icons.search)
                  ],
          )
        ]; },

      body: SingleChildScrollView(
        child: Column(
            children: [
              Container(
                height: 20,
                width: 100,
                decoration: BoxDecoration(

                ),


              ),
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
                        itemCount: c.length,
                        itemBuilder: (BuildContext,index){
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 80,
                              width: 100,
                              decoration: BoxDecoration(
                                image: DecorationImage
                                  (image: AssetImage(c[index].image),fit: BoxFit.fill),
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
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Continue watching for",style: TextStyle(fontSize: 21,color: Colors.orange),),
                          ),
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
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Only on netflix",style: TextStyle(fontSize: 23,color: Colors.pinkAccent),),
                      )),
        
                  SizedBox(height: 150,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: c.length,
                        itemBuilder: (BuildContext,index){
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 60,
                              width: 100,
                              decoration: BoxDecoration(
                                image: DecorationImage
                                  (image: AssetImage(c[index].image),fit: BoxFit.fill),
        
                              ),
        
                            ),
                          );
                        }
                    ),
                  ),
                  Align(
                      alignment: Alignment.centerLeft,
        
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("Today's Top picks For You",style: TextStyle(fontSize: 21,color: Colors.blueAccent),),
                      )),
                  SizedBox(height: 250,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: c.length,
                        itemBuilder: (BuildContext,index){
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 250,
                              width: 150,
                              decoration: BoxDecoration(
                                image: DecorationImage
                                  (image: AssetImage(c[index].image),fit: BoxFit.fill),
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
                        itemCount: c.length,
                        itemBuilder: (BuildContext,index){
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: 60,
                              width: 100,
                              decoration: BoxDecoration(
                                image: DecorationImage
                                  (image: AssetImage(c[index].image),fit: BoxFit.fill),
        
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
      ),
      )
    );
  }
}
class aim {
  String? image;
  String? text;

  aim(this.image,this.text);
}

List c= data.map((e)=>aim(e["image"], e["text"])).toList();

var data = [
  {"image":"assets/nah.png"},
  {"image":"assets/mny.png"},
  {"image":"assets/chil.png"},
  {"image":"assets/spr.png"},
  {"image":"assets/wd.png"},
  {"image":"assets/yr.png"},
  {"image":"assets/img_1.png"},
  {"image":"assets/avd.png"},
  {"image":"assets/mv3.png"},
  {"image":"assets/mv2.png"},
];