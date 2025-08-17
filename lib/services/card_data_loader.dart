import 'package:flutter/services.dart' show rootBundle;
import 'dart:async' show Future;
import 'package:csv/csv.dart';
import 'package:myapp/core/models/models.dart' as models;
import 'package:flutter/material.dart' as material; // Use material prefix

class CardDataLoader {
  static Future<List<models.Card>> loadCardData(material.BuildContext context) async {
    final List<String> csvFilePaths = [
      // Add the paths to all your category CSV files here with brackets
 'assets/Data/card_game_data(Central_Africa).csv',
 'assets/Data/card_game_data(China).csv', // Added China based on previous list
 'assets/Data/card_game_data(Conspiracy_Myths).csv',
 'assets/Data/card_game_data(Cryptids_Global).csv', // Included from previous list
 'assets/Data/card_game_data(Europe).csv', // Included from previous list
 'assets/Data/card_game_data(Household_agriculture).csv', // Corrected filename
 'assets/Data/card_game_data(Indonesia_&_Pacific_Asia).csv', // Included from previous list, corrected folder
 'assets/Data/card_game_data(Japan).csv', // Included from previous list
 'assets/Data/card_game_data(Mexico).csv', // Included from previous list
 'assets/Data/card_game_data(Middle_East).csv', // Included from previous list
 'assets/Data/card_game_data(North Africa (Egypt & Maghreb)).csv', // Included from previous list, corrected folder
 'assets/Data/card_game_data(North_America).csv', // Included from previous list
 'assets/Data/card_game_data(Pagen_old_gods).csv', // Included from previous list, corrected folder
 'assets/Data/card_game_data(Seasonal_Festive).csv', // Included from previous list, corrected folder
 'assets/Data/card_game_data(South_America).csv', // Included from previous list
 'assets/Data/card_game_data(Southeast_Asia).csv', // Included from previous list, corrected folder
    ];

    List<models.Card> allLoadedCards = [];

    for (String csvPath in csvFilePaths) {
      try {
        final String csvString = await rootBundle.loadString(csvPath);
        final List<List<dynamic>> csvList = const CsvToListConverter().convert(csvString);

        // Assuming the first row is headers, skip it
        final List<List<dynamic>> dataRows = csvList.skip(1).toList();

        for (var row in dataRows) {
          // Ensure row has enough columns based on the maximum index used (15 for Image_Name)
          if (row.length > 15) {
            try {
              // --- Extract data using column indices ---
              final String imageName = row[17].toString();
              final String id = imageName; // Generate id from Image_Name
              final String name = row[1].toString();
              final String type = row[2].toString();
              final int year = int.tryParse(row[13].toString()) ?? 0; // Handle potential parsing errors
              final String infoText = row[5].toString();
              final String category = row[2].toString(); // Using Type as category
              final String region = row[0].toString();
              
              // Handle list properties with specific separators
              final List<String> domainRole = (row[4].toString()).split('/').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
              final List<String> tags = (row[7].toString()).split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
              final String status = row[8].toString();
              final String impact = row[9].toString();
              final String confidenceBeliefLevel = row[10].toString();
              final List<String> clusterTheme = (row[11].toString()).split('/').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
              final List<String> mediaPopLinks = (row[12].toString()).split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
              final String primarySourceReference = row[14].toString();

              // --- Construct image path ---
              final String cardImagePath = 'assets/images/card_battle/cards/${imageName}.png';
              try {
              } catch (imageError) {
                print('Error loading image for card $name at path $cardImagePath: $imageError'); // Log error
                 // Optionally, you could assign a placeholder image path here
                 // cardImagePath = 'assets/placeholders/placeholder_image.png';
              }

              // --- Assign placeholder values for game stats and copyrightMark ---
              final int attack = 0;
              final int health = 0;
              final int energy = 0;
              final String rarity = "N/A";
              final int level = 0;
              final String copyrightMark = "©";
              final List<String> abilities = [];
              final List<String> weaknesses = [];
              final List<String> resistances = [];

              // --- Create models.Card object ---
              final card = models.Card(
                id: id,
                name: name,
                cardImagePath: cardImagePath,
                attack: attack,
                health: health,
                energy: energy,
                rarity: rarity,
                level: level,
                type: type,
                year: year,
                copyrightMark: copyrightMark,
                abilities: abilities,
                weaknesses: weaknesses,
                resistances: resistances,
                infoText: infoText,
                region: region,
                domainRole: domainRole,
                tags: tags,
                status: status,
                impact: impact,
                confidenceBeliefLevel: confidenceBeliefLevel,
                clusterTheme: clusterTheme,
                mediaPopLinks: mediaPopLinks,
                category: category,
                primarySourceReference: primarySourceReference,
              );
              allLoadedCards.add(card);
            } catch (e) {
              print('Error parsing card row in $csvPath: $row - $e');
              // Log error with row data
            }
          } else {
            print('Skipping row due to insufficient columns in $csvPath: $row');
            // Handle rows with insufficient columns
          }
        }
      } catch (e) {
        print('Error loading or parsing CSV file $csvPath: $e');
        // Handle file loading or parsing errors
        // Continue to the next file
      }
    }
    print('Total cards loaded: ${allLoadedCards.length}'); // Print total loaded cards
    return allLoadedCards; // Return the aggregated list of cards
  }
}
