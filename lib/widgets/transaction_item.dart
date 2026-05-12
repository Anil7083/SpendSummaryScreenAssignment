import 'package:assignmentflutter/models/spend_transaction.dart';
import 'package:assignmentflutter/theme/spend_summary_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionItem extends StatelessWidget {
  const TransactionItem({
    super.key,
    required this.transaction,
    this.showDivider = false,
  });

  final SpendTransaction transaction;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final currency = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '\u20B9',
      decimalDigits: 0,
    );
    final prefix = transaction.isExpense ? '-' : '+';
    final amountColor = transaction.isExpense
        ? SpendSummaryTheme.danger
        : SpendSummaryTheme.success;
    final amountBg = transaction.isExpense
        ? SpendSummaryTheme.danger.withOpacity(0.06)
        : SpendSummaryTheme.success.withOpacity(0.06);
    final subtitle =
        '${DateFormat('d MMM, hh:mm a').format(transaction.date)} · ${transaction.category.name}';

    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text(
                      '${transaction.merchant}  $prefix${currency.format(transaction.amount)}',
                    ),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: SpendSummaryTheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SpendSummaryTheme.border, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    height: 46,
                    width: 46,
                    decoration: BoxDecoration(
                      color:
                          transaction.category.accentColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      transaction.category.icon,
                      color: transaction.category.accentColor,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction.merchant,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.2,
                                  ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          subtitle,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    fontSize: 11.5,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: amountBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$prefix${currency.format(transaction.amount)}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: amountColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (showDivider) const SizedBox(height: 10),
      ],
    );
  }
}