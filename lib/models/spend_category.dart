import 'package:flutter/material.dart';

class SpendCategory {
  const SpendCategory({
    required this.name,
    required this.totalSpent,
    required this.icon,
    required this.accentColor,
  });

  final String name;
  final double totalSpent;
  final IconData icon;
  final Color accentColor;
}
