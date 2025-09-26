import 'package:flutter/material.dart';
import 'chat card.dart';
import 'chat.dart';
class Front extends StatefulWidget {
  const Front({super.key});

  @override
  State<Front> createState() => _FrontState();
}

class _FrontState extends State<Front> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Whats App"),
          backgroundColor:Colors.green[800],
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.qr_code_scanner),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.camera_alt_outlined),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.more_vert_rounded),
            ),
          ],
        ),
        body:Column(
          children: [
            SizedBox(
              height: 600,
              child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (BuildContext context,index){
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap:(){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatCard(
                              name: b[index].name,text: b[index].text, message: b[index].ti, time: b[index].time, isSender: b[index].yy,
                            )));
                          },
                          child: ListTile(
                            leading: CircleAvatar(
                              child: Text(b[index].text),
                            ),
                            title: Text(b[index].name,style: TextStyle(fontSize: 17),),
                            subtitle: Text(b[index].ti),
                            trailing: Text(b[index].time),
                          ),
                        ),
                      ],
                    );
                  }),
            )
          ],
        )
    );
  }
}

class aim{

  String? text;
  String ? name;
  dynamic  time;
  dynamic  ti;


  aim(this.text,this.name,this.time,this.ti);
}

List b= data.map((e)=>aim( e["text"],e["name"],e["time"],e["ti"],)).toList();

var data = [
  {"text":"P","name":"Priya","time":"today","ti":"hey i'm here" ,"yy":"hii"},
  {"text":"R","name":"Roshini","time":"3.00 PM","ti":"yeah baby","yy":"hii"},
  {"text":"V","name":"Vishwa","time":"1.00 AM","ti":"Hmm ok","yy":"hii"},
  {"text":"J","name":"Janani","time":"1.00 AM","ti":"typing...","yy":"hii"},
  {"text":"S","name":"sheerin","time":"2.00 AM","ti":"yes","yy":"hii"},
  {"text":"N","name":"nageera","time":"12.00 AM","ti":"send your marriage pics ","yy":"hii"},
  {"text":"B","name":"Bro","time":"11.00 AM","ti":"mass bro","yy":"hii"},
  {"text":"K","name":"Krishna","time":"3.00 AM","ti":"hey bro where r u ","yy":"hii"},
  {"text":"D","name":"Divya","time":"5.00 AM","ti":"how are you","yy":"hii"},
  {"text":"J","name":"Jaya","time":"9.00 AM","ti":"ok","yy":"hii"},


];
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat UI")),
      body: ListView(
        children: const [
          ChatCard(message: "Hello!", time: "10:30 AM", isSender: false,text: "hello",name: "Roshini"),
          ChatCard(message: "Hi, how are you?", time: "10:31 AM", isSender: true,text: "hello",name: "Priya"),
          ChatCard(message: "I'm good, thanks!", time: "10:32 AM", isSender: false,text: "hello",name: "vishwa"),
        ],
      ),
    );
  }
}
