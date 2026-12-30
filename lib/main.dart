import 'package:flutter/material.dart';

import 'daily_entry_page.dart';

void main() {
  runApp(const RanchControlApp());
}

class RanchControlApp extends StatelessWidget {
  const RanchControlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ranch Control',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const DailyEntryPage(),
    );
  }
}

