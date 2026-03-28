import 'package:flutter/material.dart';
void main() {
  runApp(MaterialApp(home: FontApp()));
}

class FontApp extends StatefulWidget {
  @override
  State<FontApp> createState() => _FontAppState();
}

class _FontAppState extends State<FontApp> {
  double size = 20;
  String font = "Arial";
  bool bold = false;
  bool italic = false;
  bool underline = false;
  bool showText = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Font Selector")),
      body: Column(
        children: [
          Text("Font Size"),
          Slider(
            value: size,
            min: 10,
            max: 40,
            onChanged: (v) {
              setState(() { size = v; });
            },
          ),
          DropdownButton(
            value: font,
            items: ["Arial", "Times", "Courier"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) {
              setState(() { font = v.toString(); });
            },
          ),
          CheckboxListTile(
            title: Text("Bold"),
            value: bold,
            onChanged: (v) {
              setState(() { bold = v!; });
            },
          ),

          CheckboxListTile(
            title: Text("Italic"),
            value: italic,
            onChanged: (v) {
              setState(() { italic = v!; });
            },
          ),
          CheckboxListTile(
            title: Text("Underline"),
            value: underline,
            onChanged: (v) {
              setState(() { underline = v!; });
            },
          ),
          ElevatedButton(
            child: Text("Show"),
            onPressed: () {
              setState(() { showText = true; });
            },
          ),
          if (showText)
            Text(
              "Hello Flutter",
              style: TextStyle(
                fontSize: size,
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                fontStyle: italic ? FontStyle.italic : FontStyle.normal,
                decoration:
                    underline ? TextDecoration.underline : TextDecoration.none,
              ),
            )
        ],
      ),
    );
  }
}
