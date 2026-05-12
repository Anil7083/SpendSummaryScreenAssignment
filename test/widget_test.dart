import 'package:assignmentflutter/app.dart';
import 'package:assignmentflutter/widgets/transaction_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('home screen shows 10 recent transactions and opens all screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SpendSummaryApp());
    await tester.pumpAndSettle();

    expect(find.text('Spend Summary'), findsOneWidget);
    expect(find.text('Recent Transactions'), findsOneWidget);
    expect(find.text('Showing your latest 10 transactions.'), findsOneWidget);
    expect(find.byType(TransactionItem), findsNWidgets(10));
    expect(find.text('View all'), findsAtLeastNWidgets(1));

    await tester.tap(find.text('View all').first);
    await tester.pumpAndSettle();

    expect(find.text('All Transactions'), findsOneWidget);
    expect(find.text('57 transactions'), findsOneWidget);
  });
}
