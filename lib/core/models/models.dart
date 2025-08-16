// Represents a card in the card battle mode
class Card {
  final String id;
  final String name;
  final int attack;
  int health;

  Card({
    required this.id,
    required this.name,
    required this.attack,
    required this.health,
  });

}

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