import 'package:event_c15_app/core/app_routes/routes.dart';
import 'package:event_c15_app/modules/navigation_layout/manager/navigation_layout_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widgets/home_bottom_navigation_bar.dart';

class NavigationLayoutScreen extends StatelessWidget {
  const NavigationLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NavigationLayoutProvider(),
      child: Consumer<NavigationLayoutProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: provider.tabs[provider.currentIndex],
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.createEvent);
              },
              child: Icon(Icons.add),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerDocked,
            bottomNavigationBar: HomeBottomNavigationBar(
              provider: provider,
            ),
          );
        },
      ),
    );
  }
}
