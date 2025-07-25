import 'package:event_c15_app/core/models/category_model.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryTabItem extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;

  const CategoryTabItem({
    super.key,
    required this.category,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.lightBackgroundColor : Colors.transparent,
        border: Border.all(color: AppColors.lightBackgroundColor, width: 2),
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        spacing: 8,
        children: [
          Icon(
            category.icon,
            color: isSelected
                ? AppColors.primaryColor
                : AppColors.lightBackgroundColor,
          ),
          Text(
            category.title,
            style: TextStyle(
              color: isSelected
                  ? AppColors.primaryColor
                  : AppColors.lightBackgroundColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
