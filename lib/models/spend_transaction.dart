import 'package:assignmentflutter/models/spend_category.dart';

class SpendTransaction {
  const SpendTransaction({
    required this.merchant,
    required this.date,
    required this.amount,
    required this.isExpense,
    required this.category,
  });

  final String merchant;
  final DateTime date;
  final double amount;
  final bool isExpense;
  final SpendCategory category;
}
