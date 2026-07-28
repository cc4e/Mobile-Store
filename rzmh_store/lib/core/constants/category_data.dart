import 'package:flutter/material.dart';

class CategoryData {
  final String title;
  final IconData icon;

  const CategoryData({required this.title, required this.icon});
}

const categories = [
  CategoryData(title: 'All', icon: Icons.apps),
  CategoryData(title: 'Apparel', icon: Icons.checkroom),
  CategoryData(title: 'Accessories', icon: Icons.watch),
  CategoryData(title: 'Footwear', icon: Icons.hiking),
  CategoryData(title: 'Personal Care', icon: Icons.spa),
  CategoryData(title: 'Free Items', icon: Icons.card_giftcard),
];
