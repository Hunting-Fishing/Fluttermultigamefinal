import 'package:flutter/material.dart';

class CardHolder extends StatelessWidget {
  final String cardImagePath;
  final String cardName;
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
  // New fields from CSV
  final String region;
  final List<String> domainRole;
  final List<String> tags;
  final String status;
  final String impact;
  final String confidenceBeliefLevel;
  final List<String> clusterTheme;
  final List<String> mediaPopLinks;
  final String primarySourceReference;

  const CardHolder({
    super.key,
    required this.cardImagePath,
    required this.cardName,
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
    // New fields from CSV
    required this.region,
    required this.domainRole,
    required this.tags,
    required this.status,
    required this.impact,
    required this.confidenceBeliefLevel,
    required this.clusterTheme,
    required this.mediaPopLinks,
    required this.primarySourceReference,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      // Card Image
      Positioned.fill(
        child: Image.asset(
          cardImagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Display the placeholder image if the main image fails to load
            return Image.asset('assets/game_mode/tcg_card_battle/images/placeholders/card_placeholder.png',
                fit: BoxFit.contain);
          },
        ),
      ),
        // Overlay for stats and info box
        Positioned.fill(
          child: Container(
            // Use a semi-transparent color to see the card image underneath
            color: Colors.black.withAlpha(76), // Equivalent to withOpacity(0.3)
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top area: Name, Energy, Rarity
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      cardName,
                      style: TextStyle(color: Colors.white, fontSize: 16.0),
                    ),
                    Text(
                      'Energy: $energy',
                      style: TextStyle(color: Colors.yellow, fontSize: 14.0),
                    ),
                    Text(
                      'Rarity: $rarity',
                      style: TextStyle(color: Colors.cyanAccent, fontSize: 14.0),
                    ),
                  ],
                ),
                SizedBox(height: 8.0),


                // Middle area: Type and Level (can be adjusted based on card design)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Type: $type',
                      style: TextStyle(color: Colors.white70, fontSize: 12.0),
                    ),
                    Text(
                      'Level: $level',
                      style: TextStyle(color: Colors.white70, fontSize: 12.0),
                    ),
                  ],
                ),

                SizedBox(height: 4.0),

                // Abilities
                if (abilities.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Abilities:',
                        style: TextStyle(color: Colors.blueAccent, fontSize: 12.0),
                      ),
                      ...abilities.map((ability) => Text(
                            '- $ability',
                            style: TextStyle(color: Colors.white, fontSize: 10.0),
                          )),
                    ],
                  ),
                SizedBox(height: 4.0),


                // Weaknesses
                if (weaknesses.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weaknesses:',
                        style: TextStyle(color: Colors.orangeAccent, fontSize: 12.0),
                      ),
                      ...weaknesses.map((weakness) => Text(
                            '- $weakness',
                            style: TextStyle(color: Colors.white, fontSize: 10.0),
                          )),
                    ],
                  ),
                SizedBox(height: 4.0),


                // Resistances
                if (resistances.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Resistances:',
                        style: TextStyle(color: Colors.lightGreenAccent, fontSize: 12.0),
                      ),
                      ...resistances.map((resistance) => Text(
                            '- $resistance',
                            style: TextStyle(color: Colors.white, fontSize: 10.0),
                          )),
                    ],
                ),

                Expanded(child: SizedBox()), // Flexible space to push info box down

                // Info Box
                Container(
                  color: Colors.black.withAlpha(128), // Equivalent to withOpacity(0.5)
                  padding: const EdgeInsets.all(4.0),
                  child: Text(
                    infoText,
                    style: TextStyle(color: Colors.white, fontSize: 10.0),
                  ),
                ),

                SizedBox(height: 8.0),


                // Bottom area: Attack and Health
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'Attack: $attack',
                      style: TextStyle(color: Colors.redAccent, fontSize: 16.0),
                    ),
                    Text(
                      'Health: $health',
                      style: TextStyle(color: Colors.greenAccent, fontSize: 16.0),
                    ),
                    
                    // Year and Copyright
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '$year',
                          style: TextStyle(color: Colors.white54, fontSize: 10.0),
                        ),
                        Text(
                          copyrightMark,
                          style: TextStyle(color: Colors.white54, fontSize: 10.0),
                        ),
                      ],
                    ),

                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}