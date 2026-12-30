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

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          TextFormField(
            controller: _cleanTraysController,
            decoration: const InputDecoration(labelText: 'Bandejas limpas'),
            keyboardType: TextInputType.number,
            validator: _validateNonNegativeInt,
          ),
          const SizedBox(height: 16.0),
          TextFormField(
            controller: _deadBirdsController,
            decoration: const InputDecoration(labelText: 'Aves mortas'),
            keyboardType: TextInputType.number,
            validator: _validateNonNegativeInt,
          ),
          const SizedBox(height: 24.0),
          FilledButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final cleanTrays = int.parse(_cleanTraysController.text.trim());
                final deadBirds = int.parse(_deadBirdsController.text.trim());

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Lançamento salvo: $cleanTrays bandejas limpas, $deadBirds aves mortas',
                    ),
                  ),
                );

                _cleanTraysController.clear();
                _deadBirdsController.clear();
                FocusScope.of(context).unfocus();
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }
}
