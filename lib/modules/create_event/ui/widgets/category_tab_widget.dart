import 'package:event_c15_app/core/models/category_model.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CategoryTabWidget extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryTabWidget({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          border: Border.all(color: AppColors.primaryColor, width: 2),
          borderRadius: BorderRadius.circular(1000),
        ),
        child: Row(
          spacing: 8,
          children: [
            Icon(
              category.icon,
              color: isSelected
                  ? AppColors.lightBackgroundColor
                  : AppColors.primaryColor,
            ),
            Text(
              category.title,
              style: TextStyle(
                color: isSelected
                    ? AppColors.lightBackgroundColor
                    : AppColors.primaryColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
