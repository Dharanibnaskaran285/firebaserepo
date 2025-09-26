import 'package:flutter/material.dart';

class PP8 extends StatefulWidget {
   String ? name;
   String ? text;
   PP8({super.key,required this.name, required this.text });

  @override
  State<PP8> createState() => _PP8State();
}

class _PP8State extends State<PP8> {

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.teal,
          titleSpacing: 0,
          title: Row(
            children: [
              CircleAvatar(
                radius: 18,
                child: Text(widget.text!),
              ),
              SizedBox(width: 10),
              Text(widget.name!, style: TextStyle(fontSize: 18)),
            ],
          ),
          actions: [
            Icon(Icons.call),
            SizedBox(width: 15),
            Icon(Icons.more_vert),
            SizedBox(width: 10),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(10),
                children:  [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Card(
                      color: Colors.grey,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("Hi ${widget.name}"),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Card(
                      color: Colors.green,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("I'm good, you?"),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Card(
                      color: Colors.green,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("what are you doing?"),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Card(
                      color: Colors.grey,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("i'm simply sitting you?"),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Card(
                      color: Colors.green,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("i am going to mall"),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration:  InputDecoration(
                        hintText: "Type a message",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send, color: Colors.teal),
                    onPressed: () {},
                  )
                ],
              ),
            ),
          ],
        ),
      );
  }
}