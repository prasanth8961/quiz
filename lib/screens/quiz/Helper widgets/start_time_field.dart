import 'package:flutter/material.dart';

// ==================== Start Time Field ====================
class StartTimeField extends StatelessWidget {
  final DateTime? value;
  final VoidCallback onTap;
  final String Function(DateTime) formatter;

  const StartTimeField({
    super.key,
    required this.value,
    required this.onTap,
    required this.formatter,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromARGB(255, 25, 54, 54)),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          value != null ? formatter(value!) : "Select start time",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: value != null
                ? const Color.fromARGB(255, 11, 231, 195)
                : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }
}
