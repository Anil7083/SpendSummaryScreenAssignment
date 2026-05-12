import 'package:assignmentflutter/screens/home_screen.dart';
import 'package:assignmentflutter/theme/spend_summary_theme.dart';
import 'package:flutter/material.dart';

class SpendSummaryApp extends StatelessWidget {
  const SpendSummaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: SpendSummaryTheme.build(),
      home: const HomeScreen(),
    );
  }
}
