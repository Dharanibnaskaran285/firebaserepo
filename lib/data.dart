import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class Data extends StatefulWidget {
  const Data({super.key});

  @override
  State<Data> createState() => _DataState();
}

class _DataState extends State<Data> {

  int counter = 0;

  inc() async {


    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setInt('qwe', counter);

    setState(() {
      counter++;
    });
  }

  load() async

  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    counter = await prefs.getInt('qwe')!;
  }

  @override
  void initState() {
    load();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("$counter"),
          ElevatedButton(onPressed: inc, child: Text("Add")),

        ],
      ),
    );
  }
}
