import 'package:flutter/material.dart';

class QuestionCountField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<int> onChanged;

  const QuestionCountField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: FocusNode(),
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color.fromARGB(255, 11, 231, 195),
      ),
      decoration: InputDecoration(
        labelText: "Number of Questions",
        hintText: "Enter number of questions (max 60)",
        prefixIcon: const Icon(
          Icons.quiz_outlined,
          color: Color.fromARGB(255, 11, 231, 195),
        ),
        filled: true,
        fillColor: Colors.transparent,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 25, 54, 54),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 58, 175, 183),
            width: 1.6,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        helperText: "Max limit is 60 questions",
        helperStyle: TextStyle(color: Colors.grey.shade600, fontSize: 12),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Enter number of questions";
        }
        final num = int.tryParse(value);
        if (num == null || num <= 0) {
          return "Enter a valid positive number";
        }
        if (num > 60) return "Enter below 60";
        return null;
      },
      onChanged: (val) => onChanged(int.tryParse(val) ?? 10),
    );
  }
}
