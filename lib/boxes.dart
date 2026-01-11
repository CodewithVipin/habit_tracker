import 'package:hive/hive.dart';
import 'data/models/habit_model.dart';

class Boxes {
  static Box<HabitModel> getHabits() => Hive.box<HabitModel>('habits');
}

