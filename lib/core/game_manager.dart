import 'package:flutter/material.dart';
import 'package:myapp/modes/action2d/action2d_game.dart';
import 'package:myapp/modes/strategy_sim/strategy_sim_game.dart';
import 'package:myapp/modes/card_battle/card_battle_game.dart';
import 'package:myapp/modes/base_builder/base_builder_game.dart';
import 'package:myapp/core/models/models.dart';

enum GameMode {
  action2d,
  strategySim,
  cardBattle,
  baseBuilder,
  redStringTheory,
}

class GameManager extends ChangeNotifier {
  GameMode _currentGameMode = GameMode.action2d; // Set initial mode
  BaseState _sharedState = BaseState( // Shared game state
    buildings: <String>[], // Example initial buildings
    population: 10, // Example initial population
 resources: {}, // Example initial resources
  );

  GameMode get currentGameMode => _currentGameMode;
  BaseState get sharedState => _sharedState;

  void switchMode(GameMode newMode) {
    _currentGameMode = newMode;
    notifyListeners();
  }

  // Add methods to update shared state, handle game logic transitions, etc.
  void updateSharedState(BaseState newState) {
    _sharedState = newState;
    notifyListeners();
  }

  // Method to get the current game widget based on mode
  Widget get currentModeWidget {
    switch (_currentGameMode) {
      case GameMode.action2d:
        return Action2dGame(key: ValueKey(GameMode.action2d),gameManager: this);
      case GameMode.strategySim:
        return StrategySimGame(key: ValueKey(GameMode.strategySim),gameManager: this);
      case GameMode.cardBattle:
        return CardBattleGame(key: ValueKey(GameMode.cardBattle),gameManager: this);
      case GameMode.baseBuilder:
        return BaseBuilderGame(key: ValueKey(GameMode.baseBuilder),gameManager: this);
      default:
        return Container(); // Fallback or error widget
    }
}
}