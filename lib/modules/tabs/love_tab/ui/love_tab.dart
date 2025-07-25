import 'package:event_c15_app/core/widgets/custom_event_widget.dart';
import 'package:event_c15_app/modules/tabs/love_tab/manager/love_tab_provider.dart';
import 'package:event_c15_app/modules/tabs/love_tab/ui/widgets/search_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoveTab extends StatelessWidget {
  const LoveTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => LoveTabProvider(),
      child: SafeArea(
        child: Column(
          children: [
            SearchFieldWidget(),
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
