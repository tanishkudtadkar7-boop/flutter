import 'package:flutter/material.dart';

void main() {
  runApp(AlphabetApp());
}

class AlphabetApp extends StatelessWidget {
  const AlphabetApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Alphabet App",
      home: AlphabetScreen(),
    );
  }
}

class AlphabetScreen extends StatefulWidget {
  const AlphabetScreen({super.key});
  @override
  _AlphabetScreenState createState() => _AlphabetScreenState();
}

class _AlphabetScreenState extends State<AlphabetScreen> {
  String selectedLetter = "";
  String imagePath = "";
  List<String> alphabets = [
    'A','B','C','D','E','F','G','H','I','J','K','L','M',
    'N','O','P','Q','R','S','T','U','V','W','X','Y','Z'
  ];
  void showImage(String letter) {
    setState(() {
      selectedLetter = letter;
      imagePath = "assets/${letter.toLowerCase()}.jpg";
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Alphabet Image App"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 10),
          if (imagePath != "")
            Column(
              children: [
                Text(
                  "Letter: $selectedLetter",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Image.asset(
                  imagePath,
                  height: 150,
                ),
              ],
            ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
              ),
              itemCount: alphabets.length,
              itemBuilder: (context, index) {
                String letter = alphabets[index];
                return GestureDetector(
                  onTap: () {
                    showImage(letter);
                  },
                  child: Card(
                    elevation: 4,
                    margin: EdgeInsets.all(8),
                    child: Center(
                      child: Text(
                        letter,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
