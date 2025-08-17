import 'dart:collection';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:myapp/core/models/models.dart' as models;
import 'package:myapp/services/card_data_loader.dart';

class CardService extends ChangeNotifier {
  final List<models.Card> _allCards = [];
  UnmodifiableListView<models.Card> get allCards => UnmodifiableListView(_allCards);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get loadError => _error;

  Future<void> loadCards(BuildContext context, {bool forceReload = false}) async {
    if (_isLoading) return;
    if (_allCards.isNotEmpty && !forceReload) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final cards = await CardDataLoader.loadCardData(context);
      _allCards
        ..clear()
        ..addAll(cards);
      developer.log('Loaded ${_allCards.length} cards', name: 'CardService');
    } catch (e, st) {
      _error = 'Failed to load cards: $e';
      developer.log(_error!, name: 'CardService', error: e, stackTrace: st);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> reload(BuildContext context) => loadCards(context, forceReload: true);

  List<models.Card> filterCards({
    String query = '',
    List<String> selectedCategories = const ['All Categories'],
  }) {
    final q = query.trim().toLowerCase();

    bool contains(String? s) => (s ?? '').toLowerCase().contains(q);
    bool anyContains(List<String>? list) =>
        (list ?? const <String>[]).any((v) => (v).toLowerCase().contains(q));
    bool catMatch(String? cat) =>
        selectedCategories.contains('All Categories') ||
        selectedCategories.contains((cat ?? '').trim());

    return _allCards.where((card) {
      final searchMatch = q.isEmpty ||
          contains(card.name) ||
          contains(card.type) ||
          contains(card.category) ||
          anyContains(card.domainRole) ||
          anyContains(card.tags) ||
          anyContains(card.clusterTheme) ||
          anyContains(card.mediaPopLinks) ||
          contains(card.infoText);

      return catMatch(card.category) && searchMatch;
    }).toList();
  }

  List<String> get categories {
    final set = <String>{};
    for (final c in _allCards) {
      final cat = (c.category).trim();
      if (cat.isNotEmpty) set.add(cat);
    }
    final list = set.toList()..sort();
    return ['All Categories', ...list];
  }
}
