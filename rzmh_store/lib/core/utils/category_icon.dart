import 'package:flutter/material.dart';

class CategoryIcon {
  static IconData fromName(String category) {
    switch (category.toLowerCase()) {
      case 'apparel':
        return Icons.checkroom;

      case 'accessories':
        return Icons.watch;

      case 'footwear':
        return Icons.hiking;

      case 'personal care':
        return Icons.spa;

      case 'free items':
        return Icons.card_giftcard;

      case 'sporting goods':
        return Icons.sports_basketball;

      case 'home':
        return Icons.home;

      default:
        return Icons.category;
    }
  }
}
