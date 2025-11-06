import 'package:flutter/material.dart';

void main() {
  runApp(CricketScoreboardApp());
}

class CricketScoreboardApp extends StatelessWidget {
  const CricketScoreboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cricket Scoreboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.greenAccent,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const CricketScoreboardPage(),
    );
  }
}

class CricketScoreboardPage extends StatefulWidget {
  const CricketScoreboardPage({super.key});

  @override
  _CricketScoreboardPageState createState() => _CricketScoreboardPageState();
}

class _CricketScoreboardPageState extends State<CricketScoreboardPage> {
  int team1Runs = 0;
  int team1Wickets = 0;
  int team1Overs = 0;
  int team1Balls = 0;

  int team2Runs = 0;
  int team2Wickets = 0;
  int team2Overs = 0;
  int team2Balls = 0;

  // Player lists
  List<String> team1Players = [
    "Rohit Sharma",
    "Virat Kohli",
    "Suryakumar Yadav",
    "KL Rahul",
    "Hardik Pandya",
    "Ravindra Jadeja",
    "MS Dhoni",
    "R Ashwin",
    "Bhuvneshwar Kumar",
    "Jasprit Bumrah",
    "Mohammed Shami",
  ];

  List<String> team2Players = [
    "David Warner",
    "Steve Smith",
    "Marnus Labuschagne",
    "Glenn Maxwell",
    "Marcus Stoinis",
    "Alex Carey",
    "Pat Cummins",
    "Mitchell Starc",
    "Josh Hazlewood",
    "Adam Zampa",
    "Cameron Green",
  ];

  void _addRun(bool isTeam1, int runs) {
    setState(() {
      if (isTeam1) {
        team1Runs += runs;
      } else {
        team2Runs += runs;
      }
    });
  }

  void _addWicket(bool isTeam1) {
    setState(() {
      if (isTeam1 && team1Wickets < 10) {
        team1Wickets++;
      } else if (!isTeam1 && team2Wickets < 10) {
        team2Wickets++;
      }
    });
  }

  void _addOver(bool isTeam1) {
    setState(() {
      if (isTeam1) {
        team1Balls++;
        if (team1Balls == 6) {
          team1Overs++;
          team1Balls = 0;
        }
      } else {
        team2Balls++;
        if (team2Balls == 6) {
          team2Overs++;
          team2Balls = 0;
        }
      }
    });
  }

  void _resetScores() {
    setState(() {
      team1Runs = 0;
      team1Wickets = 0;
      team1Overs = 0;
      team1Balls = 0;

      team2Runs = 0;
      team2Wickets = 0;
      team2Overs = 0;
      team2Balls = 0;
    });
  }

  Widget _buildTeamCard(String teamName, int runs, int wickets, int overs, int balls,
      List<String> players,
      Function(int) onRunAdd, VoidCallback onWicket, VoidCallback onOver) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.greenAccent, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.greenAccent.withAlpha(102),
              blurRadius: 8,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              teamName,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "$runs/$wickets",
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.greenAccent,
              ),
            ),
            Text(
              "Overs: $overs.$balls",
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () => onRunAdd(1),
                  child: Text("+1"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () => onRunAdd(4),
                  child: Text("4"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () => onRunAdd(6),
                  child: Text("6"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: onWicket,
                  child: Text("Wkt"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: onOver,
                  child: Text("Over"),
                ),
              ],
            ),
            Divider(color: Colors.greenAccent, thickness: 1, height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: players.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Icon(Icons.person, color: Colors.white),
                    title: Text(
                      players[index],
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cricket Scoreboard"),
        backgroundColor: Colors.greenAccent,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                _buildTeamCard("Team India", team1Runs, team1Wickets,
                    team1Overs, team1Balls, team1Players,
                    (r) => _addRun(true, r), () => _addWicket(true), () => _addOver(true)),
                _buildTeamCard("Team Australia", team2Runs, team2Wickets,
                    team2Overs, team2Balls, team2Players,
                    (r) => _addRun(false, r), () => _addWicket(false), () => _addOver(false)),
              ],
            ),
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[800],
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            icon: Icon(Icons.refresh, size: 28, color: Colors.white),
            label: Text("Reset Match",
                style: TextStyle(fontSize: 20, color: Colors.white)),
            onPressed: _resetScores,
          ),
        ],
      ),
    );
  }
}
