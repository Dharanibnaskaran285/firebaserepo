import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class Netimg extends StatefulWidget {
  const Netimg({super.key});

  @override
  State<Netimg> createState() => _NetimgState();
}

class _NetimgState extends State<Netimg> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: Center(child: Text("Network image")),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          CachedNetworkImage(
            imageUrl: "https://i.postimg.cc/7L7f0gYS/m1.jpg",
            placeholder: (context, url) => CircularProgressIndicator(),
            errorWidget: (context, url, error) => Icon(Icons.error),
            fit: BoxFit.cover,
          )
        ],
      ),
    );
  }
}