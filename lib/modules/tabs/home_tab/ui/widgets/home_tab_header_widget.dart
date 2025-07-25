import 'package:event_c15_app/core/models/category_model.dart';
import 'package:event_c15_app/core/provider/app_provider.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:event_c15_app/modules/tabs/home_tab/manager/home_tab_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'category_tab_item.dart';

class HomeTabHeaderWidget extends StatelessWidget {
  const HomeTabHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations locale = AppLocalizations.of(context)!;
    AppProvider provider = Provider.of<AppProvider>(context);
    return Container(
      decoration: BoxDecoration(
        color: provider.theme == ThemeMode.light
            ? AppColors.primaryColor
            : AppColors.darkBackgroundColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        locale.welcomeBack,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      SizedBox(height: 8),
                      Text(
                        FirebaseAuth.instance.currentUser?.displayName ??
                            'User',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          provider.changeTheme(
                            provider.theme == ThemeMode.light
                                ? ThemeMode.dark
                                : ThemeMode.light,
                          );
                        },
                        icon: Icon(
                          Icons.wb_sunny_outlined,
                          color: AppColors.lightBackgroundColor,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          provider.changeLanguage(
                            provider.local == 'en' ? 'ar' : 'en',
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.lightBackgroundColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            locale.en,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      color: AppColors.lightBackgroundColor),
                  Text(
                    'Cairo, Egypt',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.lightBackgroundColor),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Consumer<HomeTabProvider>(
              builder: (context, homeProvider, child) {
                return TabBar(
                  isScrollable: true,
                  indicatorColor: Colors.transparent,
                  dividerColor: Colors.transparent,
                  tabAlignment: TabAlignment.start,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  labelPadding: EdgeInsets.only(right: 16),
                  onTap: (index) {
                    homeProvider.changeCategory(index);
                  },
                  tabs: CategoryModel.categories
                      .map(
                        (category) => CategoryTabItem(
                          category: category,
                          isSelected: homeProvider.currentIndex ==
                              CategoryModel.categories.indexOf(category),
                        ),
                      )
                      .toList(),
                );
              },
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
