import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  bool isLight = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isLight ? ThemeData.light() : ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: Text("ListTile & Switch")),
        body: ListTile(
          leading: Icon(Icons.lightbulb),
          title: Text("Enable Light"),
          trailing: Switch(
            value: isLight,
            onChanged: (value) {
              setState(() {
                isLight = value;
              });
            },
          ),
        ),
      ),
    );
  }
}