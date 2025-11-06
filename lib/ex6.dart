import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

void main() {
  runApp(CricketApp());
}

// --------------------- MODEL CLASS ---------------------
class MatchScore {
  int? id;
  String teamName;
  int runs;
  int wickets;
  int overs;

  MatchScore({
    this.id,
    required this.teamName,
    required this.runs,
    required this.wickets,
    required this.overs,
  });

  factory MatchScore.fromRow(Map<String, dynamic> row) {
    return MatchScore(
      id: row['id'],
      teamName: row['teamName'],
      runs: row['runs'],
      wickets: row['wickets'],
      overs: row['overs'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'teamName': teamName,
      'runs': runs,
      'wickets': wickets,
      'overs': overs,
    };
  }
}

// --------------------- DATABASE HELPER ---------------------
class DatabaseHelper {
  static Database? _database;
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "cricket.db");
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE scoreboard(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            teamName TEXT,
            runs INTEGER,
            wickets INTEGER,
            overs INTEGER
          )
        ''');
      },
    );
    return _database!;
  }

  Future<int> insertScore(MatchScore score) async {
    Database db = await instance.database;
    return await db.insert('scoreboard', score.toMap());
  }

  Future<List<MatchScore>> getAllScores() async {
    Database db = await instance.database;
    final rows = await db.query('scoreboard');
    return rows.map((r) => MatchScore.fromRow(r)).toList();
  }

  Future<void> deleteAll() async {
    Database db = await instance.database;
    await db.delete('scoreboard');
  }
}

// --------------------- MAIN APP UI ---------------------
class CricketApp extends StatefulWidget {
  @override
  State<CricketApp> createState() => _CricketAppState();
}

class _CricketAppState extends State<CricketApp> {
  final _teamController = TextEditingController();
  final _runsController = TextEditingController();
  final _wicketsController = TextEditingController();
  final _oversController = TextEditingController();
  List<MatchScore> _scores = [];

  @override
  void initState() {
    super.initState();
    _loadScores();
  }

  Future<void> _loadScores() async {
    final data = await DatabaseHelper.instance.getAllScores();
    setState(() {
      _scores = data;
    });
  }

  Future<void> _addScore() async {
    final team = _teamController.text.trim();
    final runs = int.tryParse(_runsController.text) ?? 0;
    final wickets = int.tryParse(_wicketsController.text) ?? 0;
    final overs = int.tryParse(_oversController.text) ?? 0;

    if (team.isEmpty) return;

    MatchScore score = MatchScore(
      teamName: team,
      runs: runs,
      wickets: wickets,
      overs: overs,
    );

    await DatabaseHelper.instance.insertScore(score);
    _teamController.clear();
    _runsController.clear();
    _wicketsController.clear();
    _oversController.clear();
    _loadScores();
  }

  Future<void> _clearAll() async {
    await DatabaseHelper.instance.deleteAll();
    _loadScores();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cricket Scoreboard',
      home: Scaffold(
        appBar: AppBar(
          title: Text('🏏 Cricket Scoreboard'),
          actions: [
            IconButton(
              icon: Icon(Icons.delete_forever),
              onPressed: _clearAll,
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(children: [
            TextField(
              controller: _teamController,
              decoration: InputDecoration(labelText: 'Team Name'),
            ),
            TextField(
              controller: _runsController,
              decoration: InputDecoration(labelText: 'Runs'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _wicketsController,
              decoration: InputDecoration(labelText: 'Wickets'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _oversController,
              decoration: InputDecoration(labelText: 'Overs'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addScore,
              child: Text('Add Score'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _scores.length,
                itemBuilder: (context, index) {
                  final s = _scores[index];
                  return Card(
                    color: s.wickets >= 10
                        ? Colors.red[100]
                        : Colors.green[100],
                    child: ListTile(
                      title: Text('${s.teamName}'),
                      subtitle: Text(
                        'Runs: ${s.runs}, Wickets: ${s.wickets}, Overs: ${s.overs}',
                      ),
                    ),
                  );
                },
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
