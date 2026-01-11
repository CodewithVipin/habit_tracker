import 'package:flutter/material.dart';
import 'package:habit_tracker/core/constants.dart';
import '../../data/models/habit_model.dart';
import '../../data/datasource/hive_service.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

class HabitProvider extends ChangeNotifier {
  List<HabitModel> habits = [];

  void loadHabits() {
    habits = HiveService.getAllHabits();
    notifyListeners();
  }

  void updateHabit(HabitModel habit) async {
    await HiveService.updateHabit(habit);
    loadHabits();
  }

  void addHabit(String name) {
    if (name.trim().isEmpty) return;

    final habit = HabitModel(
      id: const Uuid().v4(),
      name: name,
      createdAt: DateTime.now(),
      records: {},
    );

    HiveService.addHabit(habit);
    loadHabits();
  }

  void toggleToday(HabitModel habit) {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    habit.records[today] = !(habit.records[today] ?? false);
    HiveService.updateHabit(habit);
    loadHabits();
  }

  int calculateCompletionPercent(HabitModel habit) {
    if (habit.records.isEmpty) return 0;

    final completed = habit.records.values.where((v) => v).length;
    return ((completed / AppConstants.heatMapDays) * 100).round();
  }

  void deleteHabit(String id) {
    HiveService.deleteHabit(id);
    loadHabits();
  }

  bool isMilestone(int streak) {
    return [7, 30, 100, 365].contains(streak);
  }

  int calculateCurrentStreak(HabitModel habit) {
    int streak = 0;
    DateTime day = DateTime.now();

    while (true) {
      final key = DateFormat('yyyy-MM-dd').format(day);

      if (habit.records[key] == true) {
        streak++;
        day = day.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }
}
