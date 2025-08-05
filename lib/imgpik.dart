import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'imgpik.dart';
class Imgpik extends StatefulWidget {
  const Imgpik({super.key});

  @override
  State<Imgpik> createState() => _ImgpikState();

  Future<File?> pickImage({required source}) async {}
}

class _ImgpikState extends State<Imgpik> {
  File? _image;


  Future<void> _pickImage() async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }

  Future<void> _pickImagecam() async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
      if (pickedFile != null) {
        setState(() {
          _image = File(pickedFile.path);
        });
      }
    } catch (e) {
      print('Failed to pick image: $e');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold( appBar: AppBar(title: Center(child: const Text('Image picker',style: TextStyle(color: Colors.green),))),
      body: Center(
        child: _image == null
            ? const Text('No image selected.')
            : Image.file(_image!),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => _pickImage(),
            heroTag: 'galleryBtn',
            child: const Icon(Icons.photo_library),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            onPressed: () => _pickImagecam(),
            heroTag: 'cameraBtn',
            child: const Icon(Icons.camera_alt),
          ),
        ],
      ),

    );
  }
}



