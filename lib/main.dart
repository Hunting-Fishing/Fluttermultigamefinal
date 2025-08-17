import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import Provider
// import 'firebase_options.dart'; // Import Firebase Options
import 'package:myapp/home_page.dart'; // Import HomePage
import 'package:myapp/core/game_manager.dart'; // Import GameManager
import 'package:myapp/services/card_service.dart'; // Import CardService

void main() {
  runApp(
    MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameManager()),
        Provider<CardService>(
          create: (context) async {
            final cardService = CardService();
            await cardService.loadCards(context);
            return cardService;
          },
        ),
      ],
      child: const AppInitializer(), // Use a new widget to handle async loading
    );
  }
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

// Widget to handle asynchronous initialization and show loading indicator
class AppInitializer extends StatelessWidget {
  const AppInitializer({super.key});

  @override
  Widget build(BuildContext context) {
    // We need to access the Future from the CardService Provider
    // Since the create function in the Provider is async, Provider.of will
    // give us a Future. We use a FutureBuilder to wait for it.
    return FutureBuilder<CardService>(
      future: Provider.of<Future<CardService>>(context, listen: false),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          // Data is loaded, show the main app
          return const MaterialApp(
            home: HomePage(), // Use HomePage as the home screen
          );
        } else {
          // Still loading, show a progress indicator
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}