import 'package:assignmentflutter/models/spend_transaction.dart';
import 'package:assignmentflutter/theme/spend_summary_theme.dart';
import 'package:assignmentflutter/widgets/transaction_item.dart';
import 'package:flutter/material.dart';

class RecentTransactionsSection extends StatelessWidget {
  const RecentTransactionsSection({
    super.key,
    required this.transactions,
    required this.onViewAll,
  });

  final List<SpendTransaction> transactions;
  final VoidCallback onViewAll;

  static const int previewCount = 10;

  @override
  Widget build(BuildContext context) {
    final visibleTransactions = transactions.take(previewCount).toList();
    final remainingCount = transactions.length - visibleTransactions.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Recent Transactions',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Spacer(),
            GestureDetector(
              onTap: onViewAll,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: SpendSummaryTheme.primary.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'View all',
                  style: TextStyle(
                    color: SpendSummaryTheme.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Showing your latest $previewCount transactions',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < visibleTransactions.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i != visibleTransactions.length - 1 ? 10 : 0,
            ),
            child: TransactionItem(
              transaction: visibleTransactions[i],
              showDivider: false,
            ),
          ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: onViewAll,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: SpendSummaryTheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: SpendSummaryTheme.border, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.expand_more_rounded,
                  color: SpendSummaryTheme.primary,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  'View $remainingCount more transactions',
                  style: TextStyle(
                    color: SpendSummaryTheme.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}