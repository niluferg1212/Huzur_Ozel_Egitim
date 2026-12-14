import 'package:flutter/material.dart';

class StudentNameDialog extends StatefulWidget {
  const StudentNameDialog({super.key});

  @override
  State<StudentNameDialog> createState() => _StudentNameDialogState();
}

class _StudentNameDialogState extends State<StudentNameDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validate(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return 'Ad soyad zorunludur';
    }
    if (text.split(RegExp(r'\s+')).length < 2) {
      return 'Lütfen ad ve soyadı birlikte yazın';
    }
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, _controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Öğrenci bilgisi'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Öğrenci adı soyadı',
            border: OutlineInputBorder(),
          ),
          validator: _validate,
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Vazgeç'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Sepete ekle'),
        ),
      ],
    );
  }
}