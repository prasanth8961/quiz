import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';

class CategoryChip extends StatelessWidget {
  final String category;
  final bool isSelected;

  const CategoryChip({
    super.key,
    required this.category,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            gradient: LinearGradient(
              colors: [
                AppColors.textColor.withOpacity(isSelected ? 0.3 : 0.1),
                AppColors.textColor.withOpacity(isSelected ? 0.15 : 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: Colors.white.withOpacity(isSelected ? 0.5 : 0.2),
              width: 1.2,
            ),
          ),
          child: Text(
            category,
            style: TextStyle(
              color: isSelected
                  ? const Color.fromARGB(255, 11, 231, 195)
                  : const Color.fromARGB(255, 175, 172, 172),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
