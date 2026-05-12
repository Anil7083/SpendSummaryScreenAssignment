import 'package:assignmentflutter/models/spend_category.dart';
import 'package:assignmentflutter/models/spend_transaction.dart';
import 'package:flutter/material.dart';

class MockSpendData {
  static const double monthlySpend = 12450;
  static const double monthlyBudget = 15000;
  static const double monthlyRemaining = monthlyBudget - monthlySpend;
  static const String monthlyChange = '+12% from last month';

  static const List<SpendCategory> categories = [
    SpendCategory(
      name: 'Food',
      totalSpent: 4500,
      icon: Icons.fastfood_rounded,
      accentColor: Color(0xFFFF8A65),
    ),
    SpendCategory(
      name: 'Travel',
      totalSpent: 2200,
      icon: Icons.flight_rounded,
      accentColor: Color(0xFF4FC3F7),
    ),
    SpendCategory(
      name: 'Shopping',
      totalSpent: 3000,
      icon: Icons.shopping_bag_rounded,
      accentColor: Color(0xFF9575CD),
    ),
    SpendCategory(
      name: 'Bills',
      totalSpent: 1650,
      icon: Icons.receipt_long_rounded,
      accentColor: Color(0xFF81C784),
    ),
    SpendCategory(
      name: 'Health',
      totalSpent: 1100,
      icon: Icons.favorite_rounded,
      accentColor: Color(0xFFF06292),
    ),
    SpendCategory(
      name: 'Entertainment',
      totalSpent: 980,
      icon: Icons.movie_creation_outlined,
      accentColor: Color(0xFFFFB74D),
    ),
    SpendCategory(
      name: 'Fuel',
      totalSpent: 720,
      icon: Icons.local_gas_station_rounded,
      accentColor: Color(0xFF4DB6AC),
    ),
    SpendCategory(
      name: 'Others',
      totalSpent: 540,
      icon: Icons.more_horiz_rounded,
      accentColor: Color(0xFF90A4AE),
    ),
  ];

  static final List<SpendTransaction> transactions =
      List<SpendTransaction>.generate(57, (index) {
        const merchants = [
          'Swiggy',
          'Uber',
          'Amazon',
          'BigBasket',
          'Zomato',
          'BookMyShow',
          'Blinkit',
          'Nykaa',
          'Myntra',
          'IRCTC',
          'Apollo Pharmacy',
          'BPCL',
        ];

        final category = categories[index % categories.length];
        final merchant = merchants[index % merchants.length];
        final amount = 120 + ((index * 83) % 1850);
        final date = DateTime(
          2026,
          5,
          5,
        ).subtract(Duration(days: index % 30));
        final isExpense = index % 9 != 0;

        return SpendTransaction(
          merchant: merchant,
          date: date,
          amount: amount.toDouble(),
          isExpense: isExpense,
          category: category,
        );
      });
}
