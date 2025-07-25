import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:event_c15_app/modules/tabs/profile_tab/ui/widgets/change_lang_and_theme_section.dart';
import 'package:event_c15_app/modules/tabs/profile_tab/ui/widgets/profile_tab_header.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileTabHeader(),
        SizedBox(height: 24),
        ChangeLangAndThemeSection(),
        Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.red,
              foregroundColor: AppColors.lightBackgroundColor,
              minimumSize: Size(double.infinity, 56),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.logout_rounded,
                  color: AppColors.lightBackgroundColor,
                ),
                Text(
                  AppLocalizations.of(context)!.logout,
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(fontSize: 20),
                )
              ],
            ),
          ),
        ),
        SizedBox(height: 36)
      ],
    );
  }
}
