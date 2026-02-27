import 'package:flutter/material.dart';
import 'app_colors.dart';

class PuzzleItem {
  final String name;
  final String emoji;
  final String imagePath;
  final Color color;
  final Color bgColor;

  const PuzzleItem({
    required this.name,
    required this.emoji,
    required this.imagePath,
    required this.color,
    required this.bgColor,
  });
}

class PuzzleData {
  static const List<PuzzleItem> puzzles = [
    PuzzleItem(
      name: 'Kucing',
      emoji: '🐱',
      imagePath: 'assets/images/cat.png',
      color: AppColors.catColor,
      bgColor: Color(0xFFFFF3E0),
    ),
    PuzzleItem(
      name: 'Anjing',
      emoji: '🐶',
      imagePath: 'assets/images/dog.png',
      color: AppColors.dogColor,
      bgColor: Color(0xFFE3F2FD),
    ),
    PuzzleItem(
      name: 'Ikan',
      emoji: '🐟',
      imagePath: 'assets/images/fish.png',
      color: AppColors.fishColor,
      bgColor: Color(0xFFE8F5E9),
    ),
    PuzzleItem(
      name: 'Burung',
      emoji: '🐦',
      imagePath: 'assets/images/bird.png',
      color: AppColors.birdColor,
      bgColor: Color(0xFFF3E5F5),
    ),
  ];
}
