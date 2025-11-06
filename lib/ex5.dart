import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Data Model
class Player {
  final String name;
  final int runs;
  final int balls;

  Player({
    required this.name,
    required this.runs,
    required this.balls,
  });
}

// Main App
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cricket Scoreboard',
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/scoreboard': (context) => const ScoreboardScreen(),
      },
    );
  }
}

// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _playerController = TextEditingController();
  final _runsController = TextEditingController();
  final _ballsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cricket Scoreboard - Input"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Enter Player Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _playerController,
                decoration: const InputDecoration(
                    labelText: "Player Name", border: OutlineInputBorder()),
                validator: (value) =>
                    value!.isEmpty ? 'Enter player name' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _runsController,
                decoration: const InputDecoration(
                    labelText: "Runs Scored", border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Enter runs scored' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _ballsController,
                decoration: const InputDecoration(
                    labelText: "Balls Faced", border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Enter balls faced' : null,
              ),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final player = Player(
                        name: _playerController.text,
                        runs: int.parse(_runsController.text),
                        balls: int.parse(_ballsController.text),
                      );

                      Navigator.pushNamed(
                        context,
                        '/scoreboard',
                        arguments: player,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white),
                  child: const Text("View Scoreboard >>"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Scoreboard Screen
class ScoreboardScreen extends StatelessWidget {
  const ScoreboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final player = ModalRoute.of(context)!.settings.arguments as Player;
    double strikeRate = (player.runs / player.balls) * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cricket Scoreboard"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sports_cricket, size: 50, color: Colors.green),
                const SizedBox(height: 10),
                Text("Player: ${player.name}",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text("Runs Scored: ${player.runs}",
                    style: const TextStyle(fontSize: 18)),
                Text("Balls Faced: ${player.balls}",
                    style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text("Strike Rate: ${strikeRate.toStringAsFixed(2)}",
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple)),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white),
                  child: const Text("Go Back"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
