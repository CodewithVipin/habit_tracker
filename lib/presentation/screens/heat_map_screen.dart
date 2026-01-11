import 'package:flutter/material.dart';
import '../../data/models/habit_model.dart';
import '../widgets/heatmap_widget.dart';

class HeatMapScreen extends StatelessWidget {
  final HabitModel habit;

  const HeatMapScreen({super.key, required this.habit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${habit.name} Heat Map')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: HeatMapWidget(records: habit.records),
      ),
    );
  }
}
