import 'package:event_c15_app/core/models/category_model.dart';
import 'package:event_c15_app/core/theme/app_colors.dart';
import 'package:event_c15_app/l10n/app_localizations.dart';
import 'package:event_c15_app/modules/create_event/manager/create_event_screen_provider.dart';
import 'package:event_c15_app/modules/create_event/ui/widgets/category_tab_widget.dart';
import 'package:event_c15_app/modules/create_event/ui/widgets/custom_event_textfield.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateEventScreen extends StatelessWidget {
  const CreateEventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations locale = AppLocalizations.of(context)!;
    return ChangeNotifierProvider(
      create: (context) => CreateEventScreenProvider(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            locale.createEvent,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: AppColors.primaryColor),
          ),
        ),
        body: Consumer<CreateEventScreenProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      CategoryModel
                          .categories[provider.currentIndex].lightImagePath!,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: 48,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return CategoryTabWidget(
                          category: CategoryModel
                              .categories[index + provider.startIndex],
                          isSelected: provider.currentIndex == index + 1,
                          onTap: () {
                            provider.changeCategory(index);
                          },
                        );
                      },
                      separatorBuilder: (context, index) => SizedBox(width: 10),
                      itemCount: CategoryModel.categories.length - 1,
                    ),
                  ),
                  SizedBox(height: 16),
                  Form(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locale.title,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 8),
                        CustomEventTextfield(
                          hintText: 'Event Title',
                          prefixIcon: Icon(Icons.edit),
                        ),
                        SizedBox(height: 16),
                        Text(
                          locale.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 8),
                        CustomEventTextfield(
                          hintText: 'Event Description',
                          maxLines: 5,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.calendar_month_rounded),
                          Text(
                            locale.eventDate,
                            style: Theme.of(context).textTheme.bodyMedium,
                          )
                        ],
                      ),
                      TextButton(
                        onPressed: () async {
                          DateTime? selectedDate = await showDatePicker(
                            context: context,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(
                              Duration(days: 365),
                            ),
                            initialDate: provider.selectedDate,
                          );
                          if (selectedDate != null) {
                            provider.selectedDate = selectedDate;
                          }
                        },
                        child: Text(
                          provider.selectedDate == null
                              ? locale.chooseDate
                              : provider.dateFormat
                                  .format(provider.selectedDate!),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        spacing: 8,
                        children: [
                          Icon(Icons.watch_later_outlined),
                          Text(
                            locale.eventTime,
                            style: Theme.of(context).textTheme.bodyMedium,
                          )
                        ],
                      ),
                      TextButton(
                        onPressed: () async {
                          TimeOfDay? timeOfDay = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.now(),
                          );
                          if (timeOfDay != null) {
                            provider.selectedTime = timeOfDay;
                          }
                        },
                        child: Text(
                          provider.selectedTime == null
                              ? locale.chooseTime
                              : provider
                                  .formatTimeOfDay(provider.selectedTime!),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
