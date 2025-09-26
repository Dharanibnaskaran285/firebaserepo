import 'package:firebase/placement%20task/login.dart';
import 'package:flutter/material.dart';



class pdf extends StatefulWidget {
  const pdf({super.key});

  @override
  State<pdf> createState() => _pdfState();
}

class _pdfState extends State<pdf> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            )
        ),
        title: Text("Menu"),
        actions: [
          Icon(Icons.home),
        ],

      ),
      body:Column(
        children: [
          Card(
            elevation: 9,
            child: ListTile(

              leading: Icon(Icons.person),
              title: Text("Attendance report"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.mail),
              title: Text("mail"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.search),
              title: Text("search"),
            ),
          ),
          Card(
            elevation: 9,
            child: ListTile(
              leading: Icon(Icons.numbers),
              title: Text("number"),
            ),
          ),
          OutlinedButton(onPressed: ()
          {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
          }, child: Text("Logout")),
        ],
      ),
    );
  }
}
