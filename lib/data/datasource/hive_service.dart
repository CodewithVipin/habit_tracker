import '../../boxes.dart';
import '../models/habit_model.dart';

class HiveService {
  static Future<void> addHabit(HabitModel habit) async {
    final box = Boxes.getHabits();
    await box.put(habit.id, habit);
  }

  static Future<void> deleteHabit(String id) async {
    final box = Boxes.getHabits();
    await box.delete(id);
  }

  static List<HabitModel> getAllHabits() {
    return Boxes.getHabits().values.toList();
  }

  static Future<void> updateHabit(HabitModel habit) async {
    await habit.save();
  }
}
