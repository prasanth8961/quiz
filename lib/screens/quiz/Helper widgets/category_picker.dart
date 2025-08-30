import 'package:flutter/material.dart';

import 'category_chip.dart';

class CategoryPicker extends StatelessWidget {
  final List<String> allCategories;
  final ValueNotifier<List<String>> categoriesNotifier;

  const CategoryPicker({
    super.key,
    required this.allCategories,
    required this.categoriesNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<String>>(
      valueListenable: categoriesNotifier,
      builder: (context, categories, _) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allCategories.map((category) {
            final isSelected = categories.contains(category);
            return GestureDetector(
              onTap: () {
                final newCategories = List<String>.from(categories);
                isSelected
                    ? newCategories.remove(category)
                    : newCategories.add(category);
                categoriesNotifier.value = newCategories;
              },
              child: CategoryChip(category: category, isSelected: isSelected),
            );
          }).toList(),
        );
      },
    );
  }
}
