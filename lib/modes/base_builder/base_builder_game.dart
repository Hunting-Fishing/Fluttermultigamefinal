import 'package:flutter/material.dart';
import 'package:myapp/core/game_manager.dart'; // Assuming your project name is myapp

class BaseBuilderGame extends StatelessWidget {
  final GameManager gameManager;

  const BaseBuilderGame({super.key, required this.gameManager});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text('Action 2D Game UI goes here!'),
    );
  }
}