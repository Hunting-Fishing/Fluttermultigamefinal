import 'package:flutter/material.dart' as material;

import 'package:myapp/core/models/models.dart' as models;
import 'card_detail_screen.dart';
import 'widgets/card_holder.dart';
import 'package:myapp/services/card_data_loader.dart'; // Import CardDataLoader

class CollectionScreen extends material.StatefulWidget {
  const CollectionScreen({super.key});

  @override
  material.State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends material.State<CollectionScreen> {
  // Removed hardcoded _allCards list

  // Added state variables for loading and loaded cards
  bool _isLoading = true;
  List<models.Card> _loadedCards = [];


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
  void initState() {
    super.initState();
    _loadCards(); // Start loading cards when the widget is created
  }

  // Method to load cards asynchronously
  Future<void> _loadCards() async {
    try {
      final cards = await CardDataLoader.loadCardData(context);
      setState(() {
        _loadedCards = cards;
        _isLoading = false;
      });
    } catch (e) {
      // Handle potential errors during data loading
      print('Error loading card data: $e');
      setState(() {
        _isLoading = false; // Stop loading even if there's an error
        _loadedCards = []; // Clear cards in case of error
      });
    }
  }


  @override
  material.Widget build(material.BuildContext context) {
    // Filter logic now applies to _loadedCards
    final List<models.Card> cardsToDisplay = _isLoading ? [] : _loadedCards.where((models.Card card) {
      final categoryMatch = _selectedCategories.contains('All Categories') ||
          _selectedCategories.contains(card.category);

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


      return categoryMatch && searchMatch;
    }).toList();

    return material.Scaffold(
      appBar: material.AppBar(
        title: const material.Text('Card Collection'),
      ),
      body: _isLoading
          ? const material.Center( // Display loading indicator while loading
              child: material.CircularProgressIndicator(),
            )
          : material.Column( // Display content when loading is complete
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
                        onSelected: (bool selected) {
                          setState(() {
                            if (category == 'All Categories') {
                              _selectedCategories = [category];
                            } else if (selected) {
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
                  child: material.GridView.builder(
                    padding: const material.EdgeInsets.all(8.0),
                    gridDelegate: const material.SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: cardsToDisplay.length, // Use cardsToDisplay
                    itemBuilder: (material.BuildContext context, int index) {
                      final models.Card card = cardsToDisplay[index]; // Use cardsToDisplay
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
                ),
              ],
            ),
    );
  }
}
