class Habit {
  final String id;
  final String name;
  final DateTime createdAt;
  final Map<String, bool> records;

  Habit({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.records,
  });
}
