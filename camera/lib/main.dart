import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: CameraApp(),
  ));
}

class CameraApp extends StatefulWidget {
  @override
  _CameraAppState createState() => _CameraAppState();
}

class _CameraAppState extends State<CameraApp> {

  File? image;
  final picker = ImagePicker();

  Future captureImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if(pickedFile != null){
      setState(() {
        image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Camera App")),

      body: Center(
        child: image == null
            ? Text("No Image Captured")
            : Image.file(image!),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: captureImage,
        child: Icon(Icons.camera_alt),
      ),
    );
  }
}