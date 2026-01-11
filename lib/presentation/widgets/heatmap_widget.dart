import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class HeatMapWidget extends StatelessWidget {
  final Map<String, bool> records;

  const HeatMapWidget({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return GridView.builder(
      shrinkWrap: true,
      itemCount: 30,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
      ),
      itemBuilder: (context, index) {
        final date = today.subtract(Duration(days: index));
        final key = DateFormat('yyyy-MM-dd').format(date);
        final done = records[key] ?? false;

        return Container(
          decoration: BoxDecoration(
            color: done ? Colors.green : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      },
    );
  }
}
