import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Batsman {
  final String name;
  final int runs;
  final int balls;

  Batsman({
    required this.name,
    required this.runs,
    required this.balls,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cricket Scoreboard',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const CricketScoreBoard(),
    );
  }
}

class CricketScoreBoard extends StatefulWidget {
  const CricketScoreBoard({super.key});

  @override
  State<CricketScoreBoard> createState() => _CricketScoreBoardState();
}

class _CricketScoreBoardState extends State<CricketScoreBoard> {
  final String teamA = "India";
  final String teamB = "Australia";
  final int teamAScore = 250;
  final int teamAWickets = 4;
  final double teamAOvers = 38.2;

  final List<Batsman> batsmen = [
    Batsman(name: "Rohit Sharma", runs: 85, balls: 70),
    Batsman(name: "Virat Kohli", runs: 65, balls: 55),
  ];

  // Form controllers
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _runsController = TextEditingController();
  final _ballsController = TextEditingController();

  void _addBatsman() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        batsmen.add(
          Batsman(
            name: _nameController.text,
            runs: int.parse(_runsController.text),
            balls: int.parse(_ballsController.text),
          ),
        );
        // Clear fields
        _nameController.clear();
        _runsController.clear();
        _ballsController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Batsman Added Successfully")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cricket Scoreboard"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Match Summary
          Card(
            margin: const EdgeInsets.all(12),
            color: Colors.green[100],
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text("$teamA vs $teamB",
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    "$teamA: $teamAScore/$teamAWickets ($teamAOvers ov)",
                    style: const TextStyle(fontSize: 18, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Batsmen",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: batsmen.length,
              itemBuilder: (context, index) {
                final player = batsmen[index];
                return Card(
                  elevation: 4,
                  margin:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  child: ListTile(
                    leading: const Icon(Icons.person, color: Colors.green),
                    title: Text(player.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text(
                        "Runs: ${player.runs}, Balls: ${player.balls}, SR: ${(player.runs / player.balls * 100).toStringAsFixed(1)}"),
                  ),
                );
              },
            ),
          ),

          // Form Section
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Batsman Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Enter name' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _runsController,
                    decoration: const InputDecoration(
                      labelText: 'Runs',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter runs';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Enter a valid number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: _ballsController,
                    decoration: const InputDecoration(
                      labelText: 'Balls Faced',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter balls faced';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Enter a valid number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _addBatsman,
                    child: const Text("Add Batsman"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
