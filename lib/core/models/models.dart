// Represents a card in the card battle mode
class Card {
  final String id;
  final String name;
  final String cardImagePath;
  final int attack;
  final int health;
  final int energy;
  final String rarity;
  final int level;
  final String type;
  final int year;
  final String copyrightMark;
  final List<String> abilities;
  final List<String> weaknesses;
  final List<String> resistances;
  final String infoText;
  final String category;

  Card({
    required this.id,
    required this.name,
    required this.cardImagePath,
    required this.attack,
    required this.health,
    required this.energy,
    required this.rarity,
    required this.level,
    required this.type,
    required this.year,
    required this.copyrightMark,
    required this.abilities,
    required this.weaknesses,
    required this.resistances,
    required this.infoText,
    required this.category,
  });

}

// Represents the state of the player's inventory in the card battle mode
// You can add more fields here as needed for the game logic
// Represents the state of the player's base in the base builder mode
class BaseState {
  final Map<String, int> resources;
  final List<String> buildings;
  final int population;

  BaseState({
 required this.resources,
    required this.buildings,
    required this.population,
  });
}

// Represents a node in the red string theory conspiracy web
class ConspiracyNode {
  final String id;
  final String title;
  final String description;
  final List<String> connectedNodes;
  final bool unlocked;

  ConspiracyNode({
    required this.id,
    required this.title,
    required this.description,
    required this.connectedNodes,
    required this.unlocked,
  });
}

// You can add more data models here as needed for the game.