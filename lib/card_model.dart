import 'package:flutter/material.dart';

class CardModel {
  final int id;
  final String emoji;
  final Color cardColor;
  bool isFlipped;
  bool isMatched;

  CardModel({
    required this.id,
    required this.emoji,
    required this.cardColor,
    this.isFlipped = false,
    this.isMatched = false,
  });
}
