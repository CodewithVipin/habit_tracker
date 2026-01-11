// ignore_for_file: deprecated_member_use, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../data/models/habit_model.dart';
import '../providers/habit_provider.dart';
import '../widgets/heatmap_widget.dart';
import '../../core/constants.dart';

class HabitDetailScreen extends StatelessWidget {
  final HabitModel habit;

  const HabitDetailScreen({super.key, required this.habit});

  bool _isTodayDone(HabitModel habit) {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    return habit.records[today] ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HabitProvider>();

    // 🔥 Always get latest habit from provider
    final updatedHabit = provider.habits.firstWhere((h) => h.id == habit.id);

    final doneToday = _isTodayDone(updatedHabit);
    final streak = context.read<HabitProvider>().calculateCurrentStreak(
      updatedHabit,
    );
    return Scaffold(
      appBar: AppBar(title: Text(updatedHabit.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ☑️ TODAY CHECKLIST CARD
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () async {
                // 1️⃣ Toggle habit
                context.read<HabitProvider>().toggleToday(updatedHabit);

                // 2️⃣ Wait for 1 second
                await Future.delayed(const Duration(seconds: 1));

                // 3️⃣ Go back to Home safely
                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: doneToday
                      ? CoffeeColors.success.withOpacity(0.15)
                      : CoffeeColors.accent,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: doneToday,
                      onChanged: (_) async {
                        context.read<HabitProvider>().toggleToday(updatedHabit);

                        await Future.delayed(const Duration(seconds: 1));

                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      },
                      activeColor: CoffeeColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        "Completed today",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: CoffeeColors.primary,
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 16),
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: CoffeeColors.secondary.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Text("🔥", style: TextStyle(fontSize: 22)),
                          const SizedBox(width: 8),
                          Text(
                            "$streak day streak",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: CoffeeColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            /// 📊 HEAT MAP TITLE
            const Text("Last 30 days", style: AppTextStyles.heading),
            const SizedBox(height: AppSpacing.sm),

            HeatMapWidget(records: updatedHabit.records),
          ],
        ),
      ),
    );
  }
}
