import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:volume_controller/volume_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DeviceDemo(),
    );
  }
}

class DeviceDemo extends StatefulWidget {
  @override
  _DeviceDemoState createState() => _DeviceDemoState();
}

class _DeviceDemoState extends State<DeviceDemo> {

  int batteryLevel = 0;
  final Battery battery = Battery();

  List<File> images = [];
  final picker = ImagePicker();

  double volume = 0.5;

  // Get Battery Level
  void getBattery() async {
    final level = await battery.batteryLevel;

    setState(() {
      batteryLevel = level;
    });
  }

  // Change Orientation
  void portrait() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  void landscape() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
    ]);
  }

  // Volume Control
  void increaseVolume() {
    volume += 0.1;
    VolumeController().setVolume(volume);
  }

  void decreaseVolume() {
    volume -= 0.1;
    VolumeController().setVolume(volume);
  }

  // Pick Images from Gallery
  Future pickImages() async {
    final picked = await picker.pickMultiImage();

    if (picked != null) {
      setState(() {
        images = picked.map((e) => File(e.path)).toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Device Features")),

      body: SingleChildScrollView(
        child: Column(
          children: [

            SizedBox(height: 20),

            Text("Battery Level: $batteryLevel%"),
            ElevatedButton(
              onPressed: getBattery,
              child: Text("Check Battery"),
            ),

            Divider(),

            Text("Screen Orientation"),

            ElevatedButton(
              onPressed: portrait,
              child: Text("Portrait"),
            ),

            ElevatedButton(
              onPressed: landscape,
              child: Text("Landscape"),
            ),

            Divider(),

            Text("Volume Control"),

            ElevatedButton(
              onPressed: increaseVolume,
              child: Text("Increase Volume"),
            ),

            ElevatedButton(
              onPressed: decreaseVolume,
              child: Text("Decrease Volume"),
            ),

            Divider(),

            Text("Gallery Images"),

            ElevatedButton(
              onPressed: pickImages,
              child: Text("Open Gallery"),
            ),

            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: images.length,
              itemBuilder: (context, index) {
                return Card(
                  child: Image.file(
                    images[index],
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}