import 'package:flutter/material.dart';
class Detail extends StatefulWidget {
  String ? text;
  String?ddl;
  String ? det;
  Detail({super.key, required this.text,required this.ddl, required this.det});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.text!),
      ),
      body: Column(
        children: [
          ListTile(
            title: Text(widget.ddl!,style:
            TextStyle(
              fontSize: 25,
              color: Colors.deepPurple,
            ),),
            subtitle: Text(widget.det!,style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,

            ),),
          )

        ],
      ),
    );
  }
}
