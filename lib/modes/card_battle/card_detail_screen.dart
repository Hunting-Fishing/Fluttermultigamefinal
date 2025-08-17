import 'package:myapp/core/models/models.dart' as models; // Import models with prefix
import 'package:flutter/material.dart' as material; // Import material with prefix

class CardDetailScreen extends material.StatelessWidget {
  final models.Card card; // Use models.Card

  const CardDetailScreen({
    super.key, // Use material.Key
    required this.card,
  });

  @override
  material.Widget build(material.BuildContext context) {
    return material.Scaffold(
      appBar: material.AppBar(
        title: material.Text(card.name),
      ),
      body: material.SingleChildScrollView(
        padding: const material.EdgeInsets.all(16.0),
        child: material.Column(
          crossAxisAlignment: material.CrossAxisAlignment.start,
          children: [
            material.Center(
              child: material.Image.asset(
                card.cardImagePath,
                width: 250, // Adjust size as needed
                height: 350, // Adjust size as needed
                fit: material.BoxFit.contain,
              ),
            ),
            material.SizedBox(height: 16),
            material.Text(
              card.name,
              style: material.TextStyle(fontSize: 24, fontWeight: material.FontWeight.bold),
            ),
            material.SizedBox(height: 8),
            material.Text('Type: ${card.type}'),
            material.SizedBox(height: 4),
            material.Text('Category: ${card.category}'),
            material.SizedBox(height: 16),
            material.Row(
              mainAxisAlignment: material.MainAxisAlignment.spaceAround,
              children: [
                material.Column(
                  children: [
                    material.Text('Attack: ${card.attack}'),
                    const material.SizedBox(height: 4),
                    material.Text('Health: ${card.health}'),
                  ],
                ),
                material.Column(
                  children: [
                    material.Text('Energy: ${card.energy}'),
                    const material.SizedBox(height: 4),
                    material.Text('Rarity: ${card.rarity}'),
                  ],
                ),
                material.Column(
                  children: [
                    material.Text('Level: ${card.level}'),
                    material.SizedBox(height: 4),
                    material.Text('Year: ${card.year}'),
                  ],
                ),
              ],
            ),
            material.SizedBox(height: 16),
            material.Text('Copyright: ${card.copyrightMark}'),
            material.SizedBox(height: 16),
            material.Text(
              'Abilities:',
              style: material.TextStyle(fontWeight: material.FontWeight.bold),
            ),
            material.SizedBox(height: 4),
            if (card.abilities.isNotEmpty)
              ...card.abilities.map((ability) => material.Text('- $ability'))
            else
              const material.Text('None'),
            material.SizedBox(height: 16),
            material.Text(
              'Weaknesses:',
              style: material.TextStyle(fontWeight: material.FontWeight.bold),
            ),
            material.SizedBox(height: 4),
            if (card.weaknesses.isNotEmpty)
              ...card.weaknesses
                  .map((weakness) => material.Text('- $weakness'))
                  
            else
              const material.Text('None'),
            material.SizedBox(height: 16),
            material.Text(
              'Resistances:',
              style: material.TextStyle(fontWeight: material.FontWeight.bold),
            ),
            material.SizedBox(height: 4),
            if (card.resistances.isNotEmpty)
              ...card.resistances.map((resistance) => material.Text('- $resistance'))
            else
              const material.Text('None'),
            material.SizedBox(height: 16),
            material.Text(
              'Info:',
              style: material.TextStyle(fontWeight: material.FontWeight.bold),
            ),
            material.SizedBox(height: 4),
            material.Text(card.infoText),
          ],
        ),
      ),
    );
  }
}


