import 'package:flutter/material.dart';
import 'package:myapp/core/game_manager.dart';
// Import with prefix

class CardBattleGame extends StatefulWidget {
  const CardBattleGame({super.key, required this.gameManager});

  final GameManager gameManager;

  @override
 CardBattleGameState createState() => CardBattleGameState();
}

class CardBattleGameState extends State<CardBattleGame> {
  // Game state variables
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Card Battle"),
      ),
      body: Column(
 mainAxisAlignment: MainAxisAlignment.spaceBetween,
 children: <Widget>[
        const Center(child: Text('Card Battle Game Placeholder')),
        ],
      ),
    );
  }
}