import 'package:flutter/material.dart' as material;
import 'package:provider/provider.dart'; // Import Provider
import 'package:myapp/core/models/models.dart' as models;
import 'package:myapp/services/card_service.dart'; // Import CardService
import 'card_detail_screen.dart';
import 'widgets/card_holder.dart';

class CollectionScreen extends material.StatefulWidget {  const CollectionScreen({super.key});  @override  material.State<CollectionScreen> createState() => _CollectionScreenState();}// Define the State class for CollectionScreenclass _CollectionScreenState extends material.State<CollectionScreen> {

  List<String> _selectedCategories = ['All Categories'];
  String _searchText = '';

  // Keep _allCategories for filtering UI, but we might want to populate this
  // dynamically from the loaded card data later.
  final List<String> _allCategories = [
    'All Categories',
    'Europe',
    'North America',
    'Mexico',
    'Asia',
    'Africa',
    'Pacific Ocean',
    'Middle East',
    'South America',
    'Pagan Old Gods',
    'Household Agriculture',
    'Seasonal Festival',
    'Conspiracy Myths',
    'Cryptids Global',
  ];

  @override
  material.Widget build(material.BuildContext context) {
    // Access the CardService via Provider
    final cardService = Provider.of<CardService>(context);
    // Access the loaded cards from the CardService
    final List<models.Card> allCards = cardService.allCards;

    final List<models.Card> cardsToDisplay = allCards.where((models.Card card) {
      final searchMatch = _searchText.isEmpty ||
          card.name.toLowerCase().contains(_searchText.toLowerCase()) ||
          card.type.toLowerCase().contains(_searchText.toLowerCase()) ||
          card.category.toLowerCase().contains(_searchText.toLowerCase()) ||
          // Update filtering for new list properties (using empty list check for placeholders)
          card.domainRole.any((role) => role.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.tags.any((tag) => tag.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.clusterTheme.any((theme) => theme.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.mediaPopLinks.any((link) => link.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.infoText.toLowerCase().contains(_searchText.toLowerCase());

      final categoryMatch = _selectedCategories.contains('All Categories') ||
          _selectedCategories.contains(card.category);

      return categoryMatch && searchMatch;
    }).toList();

    return material.Scaffold(
      appBar: material.AppBar(
        title: const material.Text('Card Collection'),
        // Add a refresh button for testing data reloading
        // actions: [
        //   material.IconButton(
        //     icon: const material.Icon(material.Icons.refresh),
        //     onPressed: () async {
        //       // You could potentially add a method to CardService to reload data
        //       // await Provider.of<CardService>(context, listen: false).loadCards(context);
        //       // This is just an example, reloading might require more complex state management
        //     },
        //   ),
        // ],
      ),
      body: material.Column(
        children: [
          material.Padding(
            padding: const material.EdgeInsets.all(8.0),
            child: material.TextField(
              decoration: material.InputDecoration(
                labelText: 'Search Cards',
                border: const material.OutlineInputBorder(),
                prefixIcon: const material.Icon(material.Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  _searchText = value;
                });
              },
            ),
          ),
          material.Padding(
            padding: const material.EdgeInsets.all(8.0),
            child: material.Wrap(
              spacing: 8.0,
              children: _allCategories.map((category) {
                return material.FilterChip(
                  label: material.Text(category),
                  selected: _selectedCategories.contains(category),
                  onSelected: (value) {
                    setState(() {
                      if (category == 'All Categories') {
                        _selectedCategories = [category];
                      } else if (value) {
                        _selectedCategories.remove('All Categories');
                        _selectedCategories.add(category);
                      } else {
                        _selectedCategories.remove(category);
                        if (_selectedCategories.isEmpty) {
                          _selectedCategories.add('All Categories');
                        }
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ),
          material.Expanded(
            child: material.FutureBuilder<List<models.Card>>(
              // The future to wait for is the loading of cards by the CardService
              // Since loadCards is called in main, cardService.allCards will eventually be populated
              // A better approach would be for CardService to expose a Future or Stream
              // but for this refactor, we assume allCards is populated after the initial load.
              // If cardService.allCards is empty initially, consider making CardService
              // a ChangeNotifier and notifying listeners when cards are loaded, or
              // expose a Future<List<models.Card>> from CardService.
              // For now, we'll rely on the fact that the Future in main completes.
              // A simplified approach here, assuming initial load completes quickly:
              future: Future.value(cardService.allCards), // This is not ideal for async loading
              builder: (context, snapshot) {
                if (snapshot.connectionState == material.ConnectionState.waiting) {
                  return const material.Center(child: material.CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return material.Center(child: material.Text('Error loading cards: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const material.Center(child: material.Text('No cards loaded.'));
                } else {
                  // Data is loaded, build the GridView
                  final loadedCards = snapshot.data!;
                  final filteredCards = loadedCards.where((models.Card card) {
                    final searchMatch = _searchText.isEmpty ||
                        card.name.toLowerCase().contains(_searchText.toLowerCase()) ||
                        card.type.toLowerCase().contains(_searchText.toLowerCase()) ||
                        card.category.toLowerCase().contains(_searchText.toLowerCase()) ||
                        card.domainRole.any((role) => role.toLowerCase().contains(_searchText.toLowerCase())) ||
                        card.tags.any((tag) => tag.toLowerCase().contains(_searchText.toLowerCase())) ||
                        card.clusterTheme.any((theme) => theme.toLowerCase().contains(_searchText.toLowerCase())) ||
                        card.mediaPopLinks.any((link) => link.toLowerCase().contains(_searchText.toLowerCase())) ||
                        card.infoText.toLowerCase().contains(_searchText.toLowerCase());

                    final categoryMatch = _selectedCategories.contains('All Categories') ||
                        _selectedCategories.contains(card.category);

                    return categoryMatch && searchMatch;
                  }).toList();

                  return material.GridView.builder(
                    padding: const material.EdgeInsets.all(8.0),
                    gridDelegate: const material.SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: filteredCards.length,
                    itemBuilder: (material.BuildContext context, int index) {
                      final models.Card card = filteredCards[index];
                      return material.InkWell(
                        onTap: () {
                          material.Navigator.push(
                            context,
                            material.MaterialPageRoute(
                              builder: (material.BuildContext context) => CardDetailScreen(card: card),
                            ),
                          );
                        },
                        child: CardHolder(
                          cardImagePath: card.cardImagePath,
                          cardName: card.name,
                          attack: card.attack, // These will be placeholder values
                          health: card.health, // These will be placeholder values
                          energy: card.energy, // These will be placeholder values
                          rarity: card.rarity, // These will be placeholder values
                          level: card.level, // These will be placeholder values
                          type: card.type,
                          year: card.year,
                          copyrightMark: card.copyrightMark, // This will be a placeholder value
                          abilities: card.abilities, // These will be placeholder values
                          weaknesses: card.weaknesses, // These will be placeholder values
                          resistances: card.resistances, // These will be placeholder values
                          infoText: card.infoText,
                          // New fields from CSV
                          region: card.region,
                          domainRole: card.domainRole,
                          tags: card.tags,
                          status: card.status,
                          impact: card.impact,
                          confidenceBeliefLevel: card.confidenceBeliefLevel,
                          clusterTheme: card.clusterTheme,
                          mediaPopLinks: card.mediaPopLinks,
                          primarySourceReference: card.primarySourceReference,

                        ),
                      );
                    },
                  ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
