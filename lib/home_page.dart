import 'package:flutter/material.dart';
import 'package:myapp/modes/action2d/action2d_game.dart';
import 'package:myapp/modes/strategy_sim/strategy_sim_game.dart';
import 'package:myapp/core/game_manager.dart';
import 'package:myapp/modes/card_battle/card_battle_game.dart';
import 'package:provider/provider.dart';
import 'package:myapp/modes/base_builder/base_builder_game.dart';
import 'package:myapp/modes/red_string_theory/red_string_hub.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final GameManager gameManager = Provider.of<GameManager>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Game Modes'),
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Action2dGame(gameManager: gameManager)),
                );
              },
              child: const Text('Action 2D Game'),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StrategySimGame(gameManager: gameManager)),
                );
              },
              child: const Text('Strategy Sim Game'),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CardBattleGame(gameManager: gameManager)),
                );
              },
              child: const Text('Card Battle Game'),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BaseBuilderGame(gameManager: gameManager)),
                );
              },
              child: const Text('Base Builder Game'),
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () { // This one was already implemented
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RedStringHub(gameManager: gameManager)),
                );
              },
              child: const Text('Red String Theory'),
            ),
          ],
        ),
      ),
    );
  }
}