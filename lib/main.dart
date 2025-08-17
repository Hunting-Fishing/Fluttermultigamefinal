// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:myapp/home_page.dart';
import 'package:myapp/core/game_manager.dart';
import 'package:myapp/services/card_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AppRoot());
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<CardService>(
      future: initializeCardService(context),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          );
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return MaterialApp(
            home: Scaffold(
              body: Center(child: Text('Failed to initialize: ${snapshot.error}')),
            ),
          );
        }

        final cardService = snapshot.data!;

        return MultiProvider(
          providers: [
            ChangeNotifierProvider<GameManager>(create: (_) => GameManager()),
            ChangeNotifierProvider<CardService>.value(value: cardService),
          ],
          child: const MyApp(),
        );
      },
    );
  }
}

Future<CardService> initializeCardService(BuildContext context) async {
  final cardService = CardService();
  await cardService.loadCards(context);
  return cardService;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
    );
  }
}
