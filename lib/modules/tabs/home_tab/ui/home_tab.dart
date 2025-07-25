import 'package:event_c15_app/core/models/category_model.dart';
import 'package:event_c15_app/core/widgets/custom_event_widget.dart';
import 'package:event_c15_app/modules/tabs/home_tab/manager/home_tab_provider.dart';
import 'package:event_c15_app/modules/tabs/home_tab/ui/widgets/home_tab_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeTabProvider(),
      child: DefaultTabController(
        length: CategoryModel.categories.length,
        child: Column(
          children: [
            HomeTabHeaderWidget(),
            SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemBuilder: (context, index) {
                  return CustomEventWidget();
                },
                separatorBuilder: (context, index) => SizedBox(
                  height: 16,
                ),
                itemCount: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
