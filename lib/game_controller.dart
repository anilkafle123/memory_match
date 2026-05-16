import 'package:flutter/material.dart';
import 'card_model.dart';

class GameController extends ChangeNotifier {
  static const List<String> _emojis = [
    '🐱','🐶','🦊','🐸','🦋','🌸','⭐','🍎',
  ];
  static const List<Color> _colors = [
    Color(0xFF7F77DD),Color(0xFF1D9E75),Color(0xFFD85A30),Color(0xFFD4537E),
    Color(0xFF378ADD),Color(0xFFBA7517),Color(0xFF639922),Color(0xFFE24B4A),
  ];

  List<CardModel> cards = [];
  List<int> flippedIndexes = [];
  int moves = 0;
  int matchedPairs = 0;
  bool isLocked = false;
  bool isGameWon = false;

  GameController() { _initGame(); }

  void _initGame() {
    moves = 0; matchedPairs = 0; isLocked = false;
    isGameWon = false; flippedIndexes = [];
    List<CardModel> deck = [];
    for (int i = 0; i < _emojis.length; i++) {
      deck.add(CardModel(id: i, emoji: _emojis[i], cardColor: _colors[i]));
      deck.add(CardModel(id: i, emoji: _emojis[i], cardColor: _colors[i]));
    }
    deck.shuffle();
    cards = List.generate(deck.length, (index) => CardModel(
      id: deck[index].id, emoji: deck[index].emoji, cardColor: deck[index].cardColor,
    ));
    notifyListeners();
  }

  void onCardTap(int index) {
    if (isLocked || cards[index].isFlipped || cards[index].isMatched) return;
    if (flippedIndexes.length >= 2) return;
    cards[index].isFlipped = true;
    flippedIndexes.add(index);
    notifyListeners();
    if (flippedIndexes.length == 2) { moves++; _checkMatch(); }
  }

  void _checkMatch() async {
    final a = flippedIndexes[0]; final b = flippedIndexes[1];
    if (cards[a].id == cards[b].id) {
      cards[a].isMatched = true; cards[b].isMatched = true;
      matchedPairs++; flippedIndexes = [];
      notifyListeners();
      if (matchedPairs == _emojis.length) { isGameWon = true; notifyListeners(); }
    } else {
      isLocked = true; notifyListeners();
      await Future.delayed(const Duration(milliseconds: 900));
      cards[a].isFlipped = false; cards[b].isFlipped = false;
      flippedIndexes = []; isLocked = false; notifyListeners();
    }
  }

  void restartGame() { _initGame(); }
}
