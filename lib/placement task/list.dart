import 'package:flutter/material.dart';

import 'detail.dart';


class listex extends StatefulWidget {
  const listex({super.key});

  @override
  State<listex> createState() => _listexState();
}

class _listexState extends State<listex> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("List",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.black),)),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 500,
            child: ListView.builder(
                itemCount:b.length ,
                itemBuilder: (BuildContext context,index){
                  return Card(
                    elevation: 9,
                    color: Colors.blueGrey[300],
                    child: GestureDetector(
                      onTap: (){
                       Navigator.push(context, MaterialPageRoute(builder: (context)=>Detail(
                           text:b[index].text , ddl: b[index].ddl,det:b[index].det)));
                      },
                      child: ListTile(
                          title: Column(
                            children: [
                              Text(b[index].text),
                              Text(b[index].ddl),
                            ],
                          )
                      ),
                    ),
                  );

                }),
          )
        ],
      ),
    );
  }
}


class aim{
  String ? text;
  String ? ddl;
  String ? det;

  aim(this.text,this.ddl,this.det);
}
List b= data.map((e)=>aim( e["text"],e["des"],e["det"])).toList();

var data = [
  {"text":"P","des":"priya","det":"i missed her "},
  {"text":"R","des":"Roshini","det":"she is my mmy we are together in same vibe"},
  {"text":"J","des":"janani","det":"she is noughiest sisy"},
  {"text":"V","des":"vishwa","det":"he is best friend"},
  {"text":"P","des":"pranish","det":"best brother"},
  {"text":"K","des":"krishna","det":"best content creater "},
  {"text":"S","des":"sabari bro","det":"bro always ultimate mass bro "},



];