import 'package:flutter/material.dart';
import 'package:quiz/core/constants/colors.dart';

class RoomKeyField extends StatelessWidget {
  final TextEditingController controller;
  final FormFieldSetter<String>? onSaved;

  const RoomKeyField({super.key, required this.controller, this.onSaved});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(
        color: AppColors.textColor,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: "Enter Room Key",
        labelStyle: const TextStyle(color: AppColors.textColor),
        prefixIcon: const Icon(Icons.vpn_key, color: Colors.teal),
        filled: true,
        fillColor: Colors.transparent,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            color: Color.fromARGB(255, 25, 54, 54),
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.teal, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
      validator: (value) =>
          value == null || value.isEmpty ? "Please enter a room key" : null,
      onSaved: onSaved,
    );
  }
}
