import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: ColorSlider()));
}

class ColorSlider extends StatefulWidget {
  @override
  _ColorSliderState createState() => _ColorSliderState();
}

class _ColorSliderState extends State<ColorSlider> {

  double r = 0;
  double g = 0;
  double b = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(r.toInt(), g.toInt(), b.toInt(), 1),
      appBar: AppBar(title: Text("RGB Slider")),
      body: Column(
        children: [

          Slider(
            min:0,
            max:255,
            value:r,
            activeColor: Colors.red,
            onChanged:(v){
              setState(() {
                r=v;
              });
            },
          ),

          Slider(
            min:0,
            max:255,
            value:g,
            activeColor: Colors.green,
            onChanged:(v){
              setState(() {
                g=v;
              });
            },
          ),

          Slider(
            min:0,
            max:255,
            value:b,
            activeColor: Colors.blue,
            onChanged:(v){
              setState(() {
                b=v;
              });
            },
          ),
        ],
      ),
    );
  }
}