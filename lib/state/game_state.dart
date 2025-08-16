import 'package:flutter/foundation.dart';

class GameState extends ChangeNotifier {
  final Set<String> _unlockedConspiracyIds = {};

  Set<String> get unlockedConspiracyIds => _unlockedConspiracyIds;

  void unlockConspiracy(String conspiracyId) {
    _unlockedConspiracyIds.add(conspiracyId);
    notifyListeners();
  }
}