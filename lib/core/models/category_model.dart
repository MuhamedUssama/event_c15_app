import 'package:event_c15_app/core/utils/app_assets.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  final String id;
  final String title;
  final IconData icon;
  final String? lightImagePath;

  const CategoryModel({
    required this.id,
    required this.title,
    required this.icon,
    this.lightImagePath,
  });

  static List<CategoryModel> categories = [
    CategoryModel(
      id: '1',
      title: 'All',
      icon: Icons.all_inclusive,
    ),
    CategoryModel(
      id: '2',
      title: 'Sports',
      icon: Icons.sports_baseball_rounded,
      lightImagePath: AppImages.sportsCategoryLight,
    ),
    CategoryModel(
      id: '3',
      title: 'Birthday',
      icon: Icons.cake,
      lightImagePath: AppImages.birthdayCategoryLight,
    ),
    CategoryModel(
      id: '4',
      title: 'Meeting',
      icon: Icons.meeting_room,
      lightImagePath: AppImages.meetingCategoryLight,
    ),
    CategoryModel(
      id: '5',
      title: 'Gaming',
      icon: Icons.gamepad_rounded,
      lightImagePath: AppImages.gamingCategoryLight,
    ),
    CategoryModel(
      id: '6',
      title: 'Eating',
      icon: Icons.fastfood_rounded,
      lightImagePath: AppImages.eatingCategoryLight,
    ),
    CategoryModel(
      id: '7',
      title: 'Holiday',
      icon: Icons.holiday_village,
      lightImagePath: AppImages.holidayCategoryLight,
    ),
    CategoryModel(
      id: '8',
      title: 'Exhibition',
      icon: Icons.messenger_outlined,
      lightImagePath: AppImages.exhibitionCategoryLight,
    ),
    CategoryModel(
      id: '9',
      title: 'WorkShop',
      icon: Icons.work_history_rounded,
      lightImagePath: AppImages.workshopCategoryLight,
    ),
    CategoryModel(
      id: '10',
      title: 'BookHub',
      icon: Icons.menu_book_rounded,
      lightImagePath: AppImages.bookClubCategoryLight,
    ),
  ];
}
