import 'package:myapp/models/conspiracy.dart';

class RedStringNode {
  final Conspiracy conspiracy;
  final List<String> connections; // List of IDs of connected nodes

  RedStringNode({
    required this.conspiracy,
    required this.connections,
  });
}