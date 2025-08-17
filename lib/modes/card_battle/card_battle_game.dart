import 'package:flutter/material.dart';
import 'package:myapp/core/game_manager.dart';
import 'package:myapp/modes/card_battle/collection_screen.dart';
class CardBattleGame extends StatefulWidget {
  const CardBattleGame({super.key, required this.gameManager});

  final GameManager gameManager;

  @override
  CardBattleGameState createState() => CardBattleGameState();
}

class CardBattleGameState extends State<CardBattleGame> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Card Battle"),
      ),
      body: Stack(
        children: <Widget>[
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/card_battle/backgrounds/deckbuilderhome.png',
              fit: BoxFit.cover,
            ),
          ),
          // Foreground Content
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              // Top Bar
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    'Profile / Stats / Settings Placeholder',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              // Center Buttons
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Play/Battle screen
                    },
                    child: Text('Play'),
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Ranked screen
                    },
                    child: Text('Ranked'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Campaign screen
                    },
                    child: Text('Campaign'),
                  ),
 SizedBox(height: 8),
 ElevatedButton(
 onPressed: () {
 // TODO: Navigate to Deck Builder screen
 },
                    child: Text('Deck Builder'),

                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CollectionScreen()),
                      );
                    },
                    child: Text('Collection'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Red String Theory screen
                    },
                    child: Text('Red String Theory'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Quests screen
                    },
                    child: Text('Quests'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Friends screen
                    },
                    child: Text('Friends'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Leaderboards screen
                    },
                    child: Text('Leaderboards'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Profile screen
                    },
                    child: Text('Profile'),
                  ),
 SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Tutorial screen
                    },
                    child: Text('Tutorial'),
                  ),
 SizedBox(height: 8),
 ElevatedButton(
 onPressed: () {
 // TODO: Navigate to Settings screen
 },
 child: Text('Settings'),
                  ),
                ],
              ),

              // Bottom Placeholder
              Expanded(
                child: Center(
                  child: Text(
                    'Audio and Rewards Placeholder',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    'Other Bottom Buttons Placeholder',
                    style: TextStyle(color: Colors.white),
                  ),
                ),

              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Audio settings
                    },
                    child: Text('Audio'),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to Rewards screen
                    },
                    child: Text('Rewards'),
                  ),
                ],

              ),
              SizedBox(height: 8),
              // Placeholder for other bottom buttons if needed
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 1'),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 2'),
                  ),
                ],

              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 3'),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 4'),
                  ),
                ],

              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 5'),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 6'),
                  ),
                ],

              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 7'),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      // TODO: Implement this button
                    },
                    child: Text('Button 8'),
                  ),
                ],

              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Placeholder for potentially more buttons
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
