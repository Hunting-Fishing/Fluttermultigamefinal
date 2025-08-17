import 'package:flutter/material.dart' as material;

import 'package:myapp/core/models/models.dart' as models;
import 'card_detail_screen.dart';
import 'widgets/card_holder.dart';

class CollectionScreen extends material.StatefulWidget {
  const CollectionScreen({super.key});

  @override
  material.State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends material.State<CollectionScreen> {
  // Dummy card data
  final List<models.Card> _allCards = [
    models.Card(
      cardImagePath: 'assets/images/card_battle/cards/33ThomasStreet.png',
      id: 'card_001',
      name: '33 Thomas Street',
      attack: 10,
      health: 20,
      energy: 3,
      rarity: 'Rare',
      level: 1,
      type: 'Location',
      year: 1974,
      copyrightMark: '©',
      abilities: ['Signal Interception'],
      weaknesses: ['EMP'],
      resistances: ['Psychic'],
      infoText: 'A skyscraper in NYC rumored to be an NSA surveillance site.',
      category: 'North America',
    ),
    models.Card(
      cardImagePath: 'assets/images/card_battle/cards/Area51.png',
      id: 'card_002',
      name: 'Area 51',
      attack: 15,
      health: 25,
      energy: 4,
      rarity: 'Epic',
      level: 5,
      type: 'Location',
      year: 1955,
      copyrightMark: '©',
      abilities: ['Alien Technology', 'Advanced Aircraft Testing'],
      weaknesses: ['Public Scrutiny'],
      resistances: ['Military Force'],
      infoText: 'A highly classified United States Air Force facility.',
      category: 'North America',
    ),
    models.Card(
      cardImagePath: 'assets/images/card_battle/cards/BermudaTriangle.png',
      id: 'card_003',
      name: 'Bermuda Triangle',
      attack: 12,
      health: 18,
      energy: 3,
      rarity: 'Uncommon',
      level: 2,
      type: 'Location',
      year: 1964,
      copyrightMark: '©',
      abilities: ['Disappearance'],
      weaknesses: ['Scientific Explanation'],
      resistances: ['Naval Power'],
      infoText: 'A region where aircraft and ships are said to disappear mysteriously.',
      category: 'Pacific Ocean',
    ),
    models.Card(
      cardImagePath: 'assets/images/card_battle/cards/Chemtrails.png',
      id: 'card_004',
      name: 'Chemtrails',
      attack: 8,
      health: 15,
      energy: 2,
      rarity: 'Common',
      level: 1,
      type: 'Event',
      year: 1996,
      copyrightMark: '©',
      abilities: ['Environmental Manipulation'],
      weaknesses: ['Scientific Consensus'],
      resistances: ['Public Awareness'],
      infoText: 'The belief that airlines are spraying harmful chemicals from the sky.',
      category: 'Conspiracy Myths',
    ),
    // Add more cards for other categories...
  ];

  List<String> _selectedCategories = ['All Categories'];
  String _searchText = '';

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
    final filteredCards = _allCards.where((models.Card card) {
      final categoryMatch = _selectedCategories.contains('All Categories') ||
          _selectedCategories.contains(card.category);

      final searchMatch = _searchText.isEmpty ||
          card.name.toLowerCase().contains(_searchText.toLowerCase()) ||
          card.type.toLowerCase().contains(_searchText.toLowerCase()) ||
          card.category.toLowerCase().contains(_searchText.toLowerCase()) ||
          card.abilities.any(
              (ability) => ability.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.weaknesses.any((weakness) =>
              weakness.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.resistances.any((resistance) =>
              resistance.toLowerCase().contains(_searchText.toLowerCase())) ||
          card.infoText.toLowerCase().contains(_searchText.toLowerCase());

      return categoryMatch && searchMatch;
    }).toList();

    return material.Scaffold(
      appBar: material.AppBar(
        title: const material.Text('Card Collection'),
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
