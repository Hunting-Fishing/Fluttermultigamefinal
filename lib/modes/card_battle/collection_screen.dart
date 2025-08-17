import 'package:flutter/material.dart' as material;
import 'package:provider/provider.dart';
import 'package:myapp/core/models/models.dart' as models;
import 'package:myapp/services/card_service.dart';
import 'card_detail_screen.dart';
import 'widgets/card_holder.dart';

class CollectionScreen extends material.StatefulWidget {
  const CollectionScreen({super.key});

  @override
  material.State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends material.State<CollectionScreen> {
  List<String> _selectedCategories = ['All Categories'];
  String _searchText = '';

  final List<String> _allCategories = [
    'All Categories', 'Europe', 'North America', 'Mexico', 'Asia', 'Africa',
    'Pacific Ocean', 'Middle East', 'South America', 'Pagan Old Gods',
    'Household Agriculture', 'Seasonal Festival', 'Conspiracy Myths', 'Cryptids Global',
  ];

  @override
  void initState() {
    super.initState();
    // We don't need to call loadCards here if it's called in main
    // and CardService is a ChangeNotifier that notifies when loaded.
    // If CardService.loadCards needs to be triggered from here,
    // it should be done in an async function and guarded by `if (mounted)`.
    // For now, assuming CardService is provided and loading is handled elsewhere.
  }

  @override
  material.Widget build(material.BuildContext context) {
    final cardService = context.watch<CardService>();
    final categories = cardService.categories.isEmpty ? _allCategories : cardService.categories;
    final isLoading = cardService.isLoading;
    final error = cardService.loadError; // Assuming CardService has a loadError property
    
    final List<models.Card> filteredCards = cardService.filterCards(
      query: _searchText,
      selectedCategories: _selectedCategories,
    );

    return material.Scaffold(
      appBar: material.AppBar(
        title: const material.Text('Card Collection'),
        actions: [
          material.IconButton(
            icon: const material.Icon(material.Icons.refresh),
            onPressed: () => cardService.reload(context),
          ),
        ],
      ),
      body: isLoading
          ? const material.Center(child: material.CircularProgressIndicator())
          : error != null
              ? material.Center(child: material.Text('Error loading cards: $error'))
              : material.Column(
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
                        children: categories.map((category) {
                          final selected = _selectedCategories.contains(category);
                          return material.FilterChip(
                            label: material.Text(category),
                            selected: selected,
                            onSelected: (value) {
                              setState(() {
                                if (category == 'All Categories') {
                                  _selectedCategories = [category];
                                } else if (value) {
                                  _selectedCategories.remove('All Categories');
                                  if (!_selectedCategories.contains(category)) {
                                    _selectedCategories.add(category);
                                  }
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
                    if (filteredCards.isEmpty)
                      material.Expanded(
                        child: material.Center(
                          child: material.Text('No cards loaded or found.'),
                        ),
                      )
                    else
                      material.Expanded(
                        child: material.GridView.builder(
                          padding: const material.EdgeInsets.all(8.0),
                          gridDelegate:
                              const material.SliverGridDelegateWithFixedCrossAxisCount(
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
                                    builder: (context) => CardDetailScreen(card: card),
                                  ),
                                );
                              },
                              child: CardHolder(
                                cardImagePath: card.cardImagePath,
                                cardName: card.name,
                                attack: card.attack,
                                health: card.health,
                                energy: card.energy,
                                rarity: card.rarity,
                                level: card.level,
                                type: card.type,
                                year: card.year,
                                copyrightMark: card.copyrightMark,
                                abilities: card.abilities,
                                weaknesses: card.weaknesses,
                                resistances: card.resistances,
                                infoText: card.infoText,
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
