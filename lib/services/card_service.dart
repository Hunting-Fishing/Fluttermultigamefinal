import 'package:flutter/material.dart';
import 'package:myapp/core/models/models.dart' as models;
import 'package:myapp/services/card_data_loader.dart';

class CardService {
  List<models.Card> _allCards = [];

  List<models.Card> get allCards => _allCards;

  Future<void> loadCards(BuildContext context) async {
    try {
      _allCards = await CardDataLoader.loadCardData(context);
      // You could potentially add sorting or initial filtering here if needed
    } catch (e) {
      print('Error loading cards into CardService: $e');
      // Handle the error appropriately, perhaps load from a cached source or show an error to the user.
    }
  }
}