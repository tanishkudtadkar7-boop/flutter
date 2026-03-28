import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Dropdown Navigation",
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  HomePageState createState() => HomePageState();
}

class HomePageState extends State<HomePage> {

  String selectedApp = "Select Application";

  List<String> apps = [
    "Google",
    "Yahoo",
    "Gmail",
    "Login"
  ];

  // URL Map
  Map<String, String> appUrls = {
    "Google": "https://www.google.com",
    "Yahoo": "https://www.yahoo.com",
    "Gmail": "https://mail.google.com",
    "Login": "https://example.com/login", // change to your real login URL
  };

  // Function to open URL
  void navigateToApp(String value) async {
    final url = appUrls[value];
    if (url == null) return;

    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!mounted) return;
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Could not open $url")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dropdown Navigation App"),
        centerTitle: true,
      ),
      body: Center(
        child: DropdownButton<String>(
          hint: Text("Select Application"),
          value: apps.contains(selectedApp) ? selectedApp : null,
          items: apps.map((String app) {
            return DropdownMenuItem(
              value: app,
              child: Text(app),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              selectedApp = value!;
            });
            navigateToApp(value!);
          },
        ),
      ),
    );
  }
}