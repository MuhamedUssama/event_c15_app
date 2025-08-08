import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CreateEventScreenProvider extends ChangeNotifier {
  int currentIndex = 1;
  int startIndex = 1;

  void changeCategory(int index) {
    currentIndex = index + startIndex;
    notifyListeners();
  }

  DateTime? _selectedDate;
  DateTime? get selectedDate => _selectedDate;
  set selectedDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  DateFormat get dateFormat => DateFormat('dd/MM/yyyy');

  TimeOfDay? _timeOfDay;
  TimeOfDay? get selectedTime => _timeOfDay;
  set selectedTime(TimeOfDay? time) {
    _timeOfDay = time;
    notifyListeners();
  }

  String formatTimeOfDay(TimeOfDay timeOfDay) {
    final now = DateTime.now();
    final dateTime = DateTime(
        now.year, now.month, now.day, timeOfDay.hour, timeOfDay.minute);

    final formatter = DateFormat('hh:mm a');
    return formatter.format(dateTime);
  }
}
