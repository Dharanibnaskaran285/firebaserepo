import 'package:firebase/Enter.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class pageone extends StatefulWidget {
  const pageone({super.key});

  @override
  State<pageone> createState() => _pageoneState();
}

class _pageoneState extends State<pageone> {


TextEditingController dlr1=TextEditingController();
TextEditingController dlr=TextEditingController();

  //var user = FirebaseAuth.instance.currentUser;


List<String> llt=[];

add() async {
  String text1 = dlr.text;
  String text2 = dlr1.text;

  llt.add("$text1\n$text2");

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.setStringList('qwe',llt);

  setState(() {

  });
}
route(String data) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
      // here we give the second screen class name
      MMM(title: data),
    ),
  ).then((dat) {
    setState(() {
      llt[llt.indexWhere((e) => e == data)] = dat;
    });
  });
}

load() async

{
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  llt = await prefs.getStringList('qwe')!;
  setState(() {

  });
}

  void initState() {
    load();
    super.initState();
  }
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(title: Center(child: Text("HOME",style: TextStyle(color:
      Colors.blueAccent),)),
      automaticallyImplyLeading:false
      ),
      body: Center(
        child: Column(
          children: [
           // Text(user!.email.toString()),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: dlr,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(15),
                        bottomLeft: Radius.circular(15),
                        topLeft: Radius.circular(15,),
                        topRight: Radius.circular(15),
                  ),
                ),
              ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: dlr1,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(15),
                      bottomLeft: Radius.circular(15),
                      topLeft: Radius.circular(15,),
                      topRight: Radius.circular(15),
                    )
                  )
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                add();
              }, child: Text("OK",style: TextStyle(fontSize: 20,color: Colors.blueAccent),)),
            ),
            SizedBox(
              height: 300,
              child: ListView.builder(
                scrollDirection: Axis.vertical,
                itemCount: llt.length,
                itemBuilder: (BuildContext, index) {
                  return GestureDetector(

                    onTap: (){
                      route(llt[index]);
                    },
                    child: Container(
                        color: Colors.cyan,
                        height: 50,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                        Text(llt[index]),
                            InkWell(
                                onTap: () {
                                  setState(() {
                                    llt.removeAt(index);
                                  });
                                },
                                child: Icon(Icons.delete)),


                          ],
                        )),
                  );
                },
              ),
            )

          ],

      )
    )
    );
  }
}
class MMM extends StatefulWidget {
  const MMM ({Key? key, required this.title}) :super(key: key);
  final String title;
  @override
  State<MMM> createState() => _MMMState();
}

class _MMMState extends State<MMM> {

  TextEditingController ylr=TextEditingController();
  TextEditingController ylr2=TextEditingController();

  @override
  void initState() {
   List lis = widget.title.split("\n");

   ylr = TextEditingController(text: lis[0]);
   ylr2= TextEditingController(text: lis[1]);


    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        children: [
          TextFormField(controller: ylr,),
          TextFormField(controller: ylr2,),
          ElevatedButton(onPressed: (){

            String dat = "${ylr.text}\n${ylr2.text}";

            Navigator.pop(context,dat);

          }, child: Text("update"))
        ],
      )
    );
  }
}

