import 'package:event_c15_app/core/utils/app_assets.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:event_c15_app/modules/navigation_layout/manager/navigation_layout_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  final NavigationLayoutProvider provider;
  const HomeBottomNavigationBar({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    AppLocalizations locale = AppLocalizations.of(context)!;

    return Theme(
      data: ThemeData(
        splashColor: Colors.transparent,
      ),
      child: BottomNavigationBar(
        currentIndex: provider.currentIndex,
        onTap: (index) {
          provider.changeTab(index);
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppIcons.home),
            activeIcon: SvgPicture.asset(AppIcons.homeActive),
            label: locale.home,
            backgroundColor: Theme.of(context).primaryColor,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppIcons.maps),
            activeIcon: SvgPicture.asset(AppIcons.mapsActive),
            label: locale.maps,
            backgroundColor: Theme.of(context).primaryColor,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppIcons.love),
            activeIcon: SvgPicture.asset(AppIcons.loveActive),
            label: locale.love,
            backgroundColor: Theme.of(context).primaryColor,
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppIcons.profile),
            activeIcon: SvgPicture.asset(AppIcons.profileActive),
            label: locale.profile,
            backgroundColor: Theme.of(context).primaryColor,
          ),
        ],
      ),
    );
  }
}
