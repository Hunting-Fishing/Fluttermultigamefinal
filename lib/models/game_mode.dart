// game_mode.dart

enum GameMode {
  redStringOfFate,
  // Add other game modes here as needed
}

abstract class GameModeConfig {
  // Define common configuration properties or methods here
  // For example:
  // int numberOfPlayers;
  // Duration timeLimit;

  const GameModeConfig();
}