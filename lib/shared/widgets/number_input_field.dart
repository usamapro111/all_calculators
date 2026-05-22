import 'package:flutter/material.dart';

class NumberInputField extends StatelessWidget {
  const NumberInputField({
    super.key,
    required this.label,
    required this.controller,
    this.suffixText,
    this.errorText,
    this.onChanged,
  });

  final String label;
  final TextEditingController controller;
  final String? suffixText;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffixText,
        errorText: errorText,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
