import 'package:flutter/material.dart';
void main() {
  runApp(MaterialApp(home: NumberApp()));
}

class NumberApp extends StatefulWidget {
  @override
  State<NumberApp> createState() => _NumberAppState();
}

class _NumberAppState extends State<NumberApp> {
  TextEditingController num = TextEditingController();
  String result = "";

  void evenOdd() {
    int n = int.parse(num.text);
    if (n % 2 == 0)
      result = "Even Number";
    else
      result = "Odd Number";
    setState(() {});
  }

  void leapYear() {
    int y = int.parse(num.text);
    if (y % 4 == 0)
      result = "Leap Year";
    else
      result = "Not Leap Year";
    setState(() {});
  }

  void prime() {
    int n = int.parse(num.text);
    int count = 0;
    for (int i = 1; i <= n; i++) {
      if (n % i == 0) count++;
    }
    if (count == 2)
      result = "Prime Number";
    else
      result = "Not Prime";
    setState(() {});
  }

  void palindrome() {
    int n = int.parse(num.text);
    int temp = n;
    int rev = 0;
    while (n > 0) {
      int r = n % 10;
      rev = rev * 10 + r;
      n ~/= 10;
    }
    if (temp == rev)
      result = "Palindrome";
    else
      result = "Not Palindrome";
    setState(() {});
  }

  void factorial() {
    int n = int.parse(num.text);
    int f = 1;
    for (int i = 1; i <= n; i++) {
      f = f * i;
    }
    result = "Factorial = $f";
    setState(() {});
  }

  void fibonacci() {
    int n = int.parse(num.text);
    int a = 0, b = 1;
    String series = "0 1 ";
    for (int i = 2; i < n; i++) {
      int c = a + b;
      series += "$c ";
      a = b;
      b = c;
    }
    result = series;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Number Operations")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: num,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter Number"),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: evenOdd, child: Text("Even/Odd")),
            ElevatedButton(onPressed: leapYear, child: Text("Leap Year")),
            ElevatedButton(onPressed: prime, child: Text("Prime")),
            ElevatedButton(onPressed: palindrome, child: Text("Palindrome")),
            ElevatedButton(onPressed: factorial, child: Text("Factorial")),
            ElevatedButton(onPressed: fibonacci, child: Text("Fibonacci")),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 18))
          ],
        ),
      ),
    );
  }
}