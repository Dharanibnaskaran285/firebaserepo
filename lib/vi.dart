import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Video extends StatefulWidget {
  const Video({super.key});

  @override
  State<Video> createState() => _VideoState();
}

class _VideoState extends State<Video> {
  late FlickManager flickManager;
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;


  void initState() {
    super.initState();
    flickManager = FlickManager(
        videoPlayerController:
        VideoPlayerController.networkUrl(Uri.parse("https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"),)
        );
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              width: 400,
              child: FlickVideoPlayer(
                  flickManager: flickManager
              ),
            ),
            Align(alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Wednesday",style: TextStyle(fontSize: 35,),),
                )),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("2022",style: TextStyle(color: Colors.grey),),
                Container(
                  height:15,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                  ),
                  child: Center(child: Text("U/A 16+",style: TextStyle(color: Colors.white),)),
                ),
                Text("1 season",style: TextStyle(color: Colors.grey),),
                Icon(Icons.hd_outlined),
                Text("AD)))"),
                Icon(Icons.speaker_notes)
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("A Torturous New Season:Aug6",style: TextStyle(fontSize: 20),),
                )),
            Container(
              height: 40,
              width: 340,
              decoration: BoxDecoration(
                color: Colors.white,
              ),
              child: Center(child: Text("Play",style: TextStyle(fontSize: 20,color: Colors.black),)),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
                height: 40,
                width: 340,
                decoration: BoxDecoration(
                  color: Colors.black38,
                ),
                child: Center(child: Text("Download E1",style: TextStyle(fontSize: 20,color: Colors.white),)),
            ),
          ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Smart,Saracastic and a little dead inside,wednesday addams investgtes a murder spree while makind new friends-and foes-at Nevermore Academy"),
            ),
            Align(alignment: Alignment.centerLeft,
                child: Text(" create:alfred Gough,Miles millar",style: TextStyle(color: Colors.grey),)),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.favorite_border),
                      Text("My list"),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.thumb_up),
                      Text("Rate"),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.share),
                      Text("share"),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.download),
                      Text("Download")
                    ],
                  ),
                ],
              )
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("Episode",style: TextStyle(fontSize: 15),),
                Text("Trailers & More ",style: TextStyle(fontSize: 14)),
                Text("More Like This",style: TextStyle(fontSize: 14),)
              ],
            ),

             Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                      Text("wednesday's SC1")
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                    Text("wednesday's SC1")
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                    Text("wednesday's SC1")
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                    Text("wednesday's SC1")
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                    Text("wednesday's SC1")
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                    Text("wednesday's SC1")
                  ],
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 100,
                        width: 200,
                        decoration: BoxDecoration(
                            color: Colors.blue
                        ),
                      ),),
                    Text("wednesday's SC1")
                  ],
                ),
              ],
             )
          ]
        ),
      )
    );
  }
}
