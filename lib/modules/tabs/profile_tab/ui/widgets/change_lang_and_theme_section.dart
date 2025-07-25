import 'package:event_c15_app/core/provider/app_provider.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChangeLangAndThemeSection extends StatelessWidget {
  const ChangeLangAndThemeSection({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations locale = AppLocalizations.of(context)!;
    AppProvider provider = Provider.of<AppProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            locale.language,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: provider.theme == ThemeMode.light
                      ? Colors.black
                      : AppColors.lightBackgroundColor,
                  fontSize: 20,
                ),
          ),
          SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButton(
              hint: Text(locale.languageName),
              borderRadius: BorderRadius.circular(16),
              icon: Icon(
                Icons.arrow_drop_down_rounded,
                color: AppColors.primaryColor,
              ),
              isExpanded: true,
              value: provider.local,
              underline: SizedBox.shrink(),
              items: provider.languageModel
                  .map(
                    (lang) => DropdownMenuItem(
                      value: lang.langCode,
                      onTap: () {
                        provider.changeLanguage(lang.langCode);
                      },
                      child: Text(
                        lang.langName,
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  fontSize: 20,
                                ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {},
            ),
          ),
          SizedBox(height: 16),
          Text(
            locale.theme,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: provider.theme == ThemeMode.light
                      ? Colors.black
                      : AppColors.lightBackgroundColor,
                  fontSize: 20,
                ),
          ),
          SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.primaryColor),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButton(
              hint: Text(provider.theme == ThemeMode.light
                  ? locale.light
                  : locale.dark),
              borderRadius: BorderRadius.circular(16),
              icon: Icon(
                Icons.arrow_drop_down_rounded,
                color: AppColors.primaryColor,
              ),
              isExpanded: true,
              value: provider.theme,
              underline: SizedBox.shrink(),
              items: [
                DropdownMenuItem(
                  value: ThemeMode.light,
                  child: Text(
                    locale.light,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontSize: 20,
                        ),
                  ),
                ),
                DropdownMenuItem(
                  value: ThemeMode.dark,
                  child: Text(
                    locale.dark,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontSize: 20,
                        ),
                  ),
                ),
              ],
              onChanged: (value) {
                provider.changeTheme(value!);
              },
            ),
          )
        ],
      ),
    );
  }
}
