import 'package:flutter/material.dart';
import 'package:ranch_control/features/daily_entries/presentation/widgets/daily_entry_form.dart';

class DailyEntryPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lançamento do dia')),
      body: const DailyEntryForm(),
    );
  }
}
