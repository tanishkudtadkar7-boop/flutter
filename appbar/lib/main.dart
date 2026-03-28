import 'package:flutter/material.dart';
void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("AppBar Example")),
      body: Center(
        child: ElevatedButton(
          child: Text("Show Message"),
          onPressed: (){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Hello Snackbar"))
            );
          },
        ),
      ),
    );
  }
}
