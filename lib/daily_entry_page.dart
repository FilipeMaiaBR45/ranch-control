import 'package:flutter/material.dart';

class DailyEntryPage extends StatelessWidget {
  const DailyEntryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lançamento do dia')),
      body: const DailyEntryForm(),
    );
  }
}

class DailyEntryForm extends StatefulWidget {
  const DailyEntryForm({super.key});

  @override
  State<DailyEntryForm> createState() => _DailyEntryFormState();
}

class _DailyEntryFormState extends State<DailyEntryForm> {
  final _formKey = GlobalKey<FormState>();
  final _cleanTraysController = TextEditingController();
  final _deadBirdsController = TextEditingController();

  DateTime _date = DateUtils.dateOnly(DateTime.now());

  @override
  void dispose() {
    _cleanTraysController.dispose();
    _deadBirdsController.dispose();
    super.dispose();
  }

  String? _validateNonNegativeInt(String? value) {
    final text = value?.trim() ?? '';

    if (text.isEmpty) {
      return 'Informe um valor';
    }

    final number = int.tryParse(text);
    if (number == null) {
      return 'Use apenas números inteiros';
    }

    if (number < 0) {
      return 'O valor não pode ser negativo';
    }

    return null;
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(today.year - 1),
      lastDate: today,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
    );

    if (picked == null) return;

    setState(() {
      _date = picked;
    });
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final cleanTrays = int.parse(_cleanTraysController.text.trim());
    final deadBirds = int.parse(_deadBirdsController.text.trim());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Lançamento de ${_formatDate(_date)} salvo: $cleanTrays bandejas limpas, $deadBirds aves mortas',
        ),
      ),
    );

    _cleanTraysController.clear();
    _deadBirdsController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today),
            title: const Text('Data de lançamento'),
            subtitle: Text(_formatDate(_date)),
            onTap: _pickDate,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _cleanTraysController,
            decoration: const InputDecoration(labelText: 'Bandejas limpas'),
            keyboardType: TextInputType.number,
            validator: _validateNonNegativeInt,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _deadBirdsController,
            decoration: const InputDecoration(labelText: 'Aves mortas'),
            keyboardType: TextInputType.number,
            validator: _validateNonNegativeInt,
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _save, child: const Text('Salvar')),
        ],
      ),
    );
  }
}
