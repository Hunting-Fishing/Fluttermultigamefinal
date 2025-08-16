class Conspiracy {
  final String id;
  final String name;
  final String description;
  bool unlocked;
  final List<String> connections;

  Conspiracy({
    required this.id,
    required this.name,
    required this.description,
    this.unlocked = false,
    required this.connections,
  });
}