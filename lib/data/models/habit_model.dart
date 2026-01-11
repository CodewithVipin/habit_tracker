import 'package:hive/hive.dart';
part 'habit_model.g.dart';

@HiveType(typeId: 0)
class HabitModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  DateTime createdAt;

  @HiveField(3)
  Map<String, bool> records;

  HabitModel({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.records,
  });
}
