import 'package:flutter/material.dart';
void main() {
  runApp(OpinionPollApp());
}

class OpinionPollApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Opinion Poll',
      debugShowCheckedModeBanner: false,
      home: PollPage(),
    );
  }
}

class PollPage extends StatefulWidget {
  @override
  _PollPageState createState() => _PollPageState();
}

class _PollPageState extends State<PollPage> {
  int yesVotes = 0;
  int noVotes = 0;
  void voteYes() {
    setState(() {
      yesVotes++;
    });
  }
  void voteNo() {
    setState(() {
      noVotes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    int totalVotes = yesVotes + noVotes;
    return Scaffold(
      appBar: AppBar(
        title: Text("Opinion Poll"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Do you like Flutter?",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            Text(
              "👍 Yes Votes: $yesVotes",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 10),

            Text(
              "👎 No Votes: $noVotes",
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            Text(
              "Total Votes: $totalVotes",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: voteYes,
            heroTag: "yes",
            child: Icon(Icons.thumb_up),
            tooltip: "Vote Yes",
          ),
          SizedBox(height: 15),
          FloatingActionButton(
            onPressed: voteNo,
            heroTag: "no",
            child: Icon(Icons.thumb_down),
            tooltip: "Vote No",
          ),
        ],
      ),
    );
  }
}
