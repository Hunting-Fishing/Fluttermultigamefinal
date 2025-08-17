import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import Provider
// import 'firebase_options.dart'; // Import Firebase Options
import 'package:myapp/home_page.dart'; // Import HomePage
import 'package:myapp/core/game_manager.dart'; // Import GameManager

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameManager()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(), // Use HomePage as the home screen
    );
  }
}