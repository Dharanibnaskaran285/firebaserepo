import 'package:flutter/material.dart';

void main() {
  runApp(const Pp());
}

class Pp extends StatelessWidget {
  const Pp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube ',
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      home: const BottomNavPage(),
    );
  }
}

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int ctrl1 = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const Center(child: Text("Shorts")),
    const Center(child: Text("Subscriptions")),
    const Center(child: Text("Library")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[ctrl1],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: ctrl1,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.white,
        onTap: (index) {
          setState(() {
            ctrl1 = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.video_collection), label: "Shorts"),
          BottomNavigationBarItem(icon: Icon(Icons.subscriptions), label: "Subscriptions"),
          BottomNavigationBarItem(icon: Icon(Icons.video_library), label: "Library"),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: Image(image: AssetImage("assets/youtu.png")),
            title: const Text("YouTube", style: TextStyle(fontSize:25,color: Colors.white,)),
            backgroundColor: Colors.black87,
            actions: const [
            Icon(Icons.cast),
            SizedBox(width: 10),
            Icon(Icons.notifications),
            SizedBox(width: 10),
            Icon(Icons.search),
            SizedBox(width: 10),

            ],
        ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/sng1.png"))
              ),
                
            ),
            Row(
              children: [
               Padding(
                 padding: const EdgeInsets.all(8.0),
                 child: Container(
                   height: 37,
                   width: 37,
                   decoration: BoxDecoration(
                     image: DecorationImage(image: AssetImage("assets/sng1.png"),fit: BoxFit.fill),
                    shape: BoxShape.circle,
        
                     )
                   ),
               ),
        
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text("watch this full song in youtube"),
                      Text("mass media 1000 views.1 day ago")
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 40),
                  child: Icon(Icons.more_vert_sharp),
                )
              ],
            ),
            Column(
              children: [
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/sng2.png"))
                  ),
        
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                          height: 37,
                          width: 37,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: AssetImage("assets/sng2.png"),fit: BoxFit.fill),
                            shape: BoxShape.circle,
        
                          )
                      ),
                    ),
        
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text("watch this full song in youtube"),
                          Text("mass media 5799 views.1 day ago")
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: Icon(Icons.more_vert_sharp),
                    )
                  ],
                ),
                Column(
                  children: [
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage("assets/sng4.png"))
                      ),
        
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              height: 37,
                              width: 37,
                              decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage("assets/sng4.png"),fit: BoxFit.fill),
                                shape: BoxShape.circle,
        
                              )
                          ),
                        ),
        
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Text("watch this full song in youtube"),
                              Text("mass media 6542 views.1 day ago")
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 40),
                          child: Icon(Icons.more_vert_sharp),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage("assets/sng3.png"))
                          ),
        
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                  height: 37,
                                  width: 37,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage("assets/chil.png"),fit: BoxFit.fill),
                                    shape: BoxShape.circle,
        
                                  )
                              ),
                            ),
        
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Text("watch this full song in youtube"),
                                  Text("mass media 4567 views.1 day ago")
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 40),
                              child: Icon(Icons.more_vert_sharp),
                            )
                          ],
                        )
        
        
                      ],
        
                    ),


                  ],

                ),


              ],

            ),


          ],

        ),
      ),
    );
  }
}
