import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/core/utils/app_assets.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:event_c15_app/modules/tabs/love_tab/manager/love_tab_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class SearchFieldWidget extends StatelessWidget {
  const SearchFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        cursorColor: Theme.of(context).primaryColor,
        cursorRadius: Radius.circular(16),
        controller: context.read<LoveTabProvider>().searchController,
        decoration: InputDecoration(
          hintText: AppLocalizations.of(context)!.searchForEvent,
          hintStyle: Theme.of(context).textTheme.displaySmall,
          prefixIcon: SvgPicture.asset(AppIcons.search, fit: BoxFit.scaleDown),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.primaryColor),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.primaryColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: AppColors.primaryColor),
          ),
        ),
      ),
    );
  }
}
