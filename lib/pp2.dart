import 'package:firebase/netflix.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(PP2());
}

class PP2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text("WhatsApp"),

          actions: [
           Padding(
             padding: const EdgeInsets.all(8.0),
             child: Icon(Icons.search),
           ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.more_vert),
            )
          ],
        ),
        body: GestureDetector(
          child: ListView(
            children: [
              ListTile(
                leading: CircleAvatar(
                  child: Text("P"),
                ),
                title: Text("Priya"),
                subtitle: Text("Heyyy"),
                trailing: Text("12:30 PM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("R"),
                ),
                title: Text("Roshini"),
                subtitle: Text("hello"),
                trailing: Text("11:15 AM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("J"),
                ),
                title: Text("janani"),
                subtitle: Text("Photo received "),
                trailing: Text("Yesterday"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("V"),
                ),
                title: Text("vishwa"),
                subtitle: Text("Typing...",style: TextStyle(color: Colors.green),),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("J"),
                ),
                title: Text("janani"),
                subtitle: Text("Photo received "),
                trailing: Text("Yesterday"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("K"),
                ),
                title: Text("Krishna"),
                subtitle: Text("hii "),
                trailing: Text("8.09 PM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("S"),
                ),
                title: Text("sutha"),
                subtitle: Text("yes "),
                trailing: Text("11.00PM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("S"),
                ),
                title: Text("sutha"),
                subtitle: Text("yes "),
                trailing: Text("11.00PM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("N"),
                ),
                title: Text("nageera"),
                subtitle: Text("ok "),
                trailing: Text("4.00PM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("S"),
                ),
                title: Text("sheerin"),
                subtitle: Text("yeah "),
                trailing: Text("1.00PM"),
              ),
              ListTile(
                leading: CircleAvatar(
                  child: Text("D"),
                ),
                title: Text("divya"),
                subtitle: Text("no "),
                trailing: Text("3.00PM"),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: CupertinoColors.systemGreen,
          child: Icon(Icons.message, color: Colors.white),
        ),
      );
  }
}