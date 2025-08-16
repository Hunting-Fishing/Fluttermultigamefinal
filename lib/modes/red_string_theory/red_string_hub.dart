import 'package:flutter/material.dart';
import 'package:myapp/core/game_manager.dart';

class RedStringHub extends StatefulWidget {
 final GameManager gameManager;

 const RedStringHub({super.key, required this.gameManager});

 @override
 RedStringHubState createState() => RedStringHubState();
}

class RedStringHubState extends State<RedStringHub> {
 // final List<Unlock> _unlocks = []; // Assuming Unlock model exists
 // TODO: Integrate unlocks from GameManager

 @override
 Widget build(BuildContext context) {
 return const Center(
 child: Text('Red String Theory Hub Placeholder'),
    );
  }
}