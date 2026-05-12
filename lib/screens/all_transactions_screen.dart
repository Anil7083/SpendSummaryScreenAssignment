import 'package:assignmentflutter/data/mock_spend_data.dart';
import 'package:assignmentflutter/models/spend_transaction.dart';
import 'package:assignmentflutter/theme/spend_summary_theme.dart';
import 'package:assignmentflutter/widgets/transaction_item.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AllTransactionsScreen extends StatelessWidget {
  const AllTransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final grouped = _groupTransactions(MockSpendData.transactions);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: const Text('All Transactions'),
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Container(
            decoration: BoxDecoration(
              color: SpendSummaryTheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SpendSummaryTheme.border),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, size: 18),
              color: SpendSummaryTheme.title,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: SpendSummaryTheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SpendSummaryTheme.border),
            ),
            child: IconButton(
              icon: const Icon(Icons.filter_list_rounded, size: 18),
              color: SpendSummaryTheme.title,
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        itemCount: grouped.length + 1,
        itemBuilder: (context, index) {
          if (index == grouped.length) {
            return Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Center(
                child: Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: SpendSummaryTheme.primary.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.check_circle_outline_rounded,
                        color: SpendSummaryTheme.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'All ${MockSpendData.transactions.length} transactions loaded',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            );
          }

          final entry = grouped[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 10, top: 16),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: SpendSummaryTheme.surfaceElevated,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        entry.$1,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: SpendSummaryTheme.title,
                              fontSize: 13,
                            ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: SpendSummaryTheme.border,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${entry.$2.length} txn${entry.$2.length > 1 ? 's' : ''}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
              for (var i = 0; i < entry.$2.length; i++)
                Padding(
                  padding: EdgeInsets.only(
                    bottom: i != entry.$2.length - 1 ? 10 : 0,
                  ),
                  child: TransactionItem(
                    transaction: entry.$2[i],
                    showDivider: false,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  List<(String, List<SpendTransaction>)> _groupTransactions(
    List<SpendTransaction> transactions,
  ) {
    final sorted = [...transactions]..sort((a, b) => b.date.compareTo(a.date));
    final grouped = <(String, List<SpendTransaction>)>[];

    for (final transaction in sorted) {
      final label = _formatDayLabel(transaction.date);
      if (grouped.isEmpty || grouped.last.$1 != label) {
        grouped.add((label, [transaction]));
      } else {
        grouped.last.$2.add(transaction);
      }
    }

    return grouped;
  }

  String _formatDayLabel(DateTime date) {
    final normalizedToday = DateTime(2026, 5, 5);
    final normalizedDate = DateTime(date.year, date.month, date.day);
    final difference = normalizedToday.difference(normalizedDate).inDays;

    if (difference == 0) return 'Today';
    if (difference == 1) return 'Yesterday';
    return DateFormat('EEEE, d MMM').format(date);
  }
}