// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants.dart';
import '../providers/habit_provider.dart';
import '../screens/add_edit_habit_screen.dart';
import 'habit_detail_screen.dart';

class HabitListScreen extends StatelessWidget {
  const HabitListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HabitProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditHabitScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),

      body: provider.habits.isEmpty
          ? const Center(
              child: Text(
                "No habits yet ☕\nTap + to add one",
                textAlign: TextAlign.center,
                style: AppTextStyles.heading,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.sm),
              itemCount: provider.habits.length,
              itemBuilder: (context, index) {
                final habit = provider.habits[index];
                final percent = provider.calculateCompletionPercent(habit);

                return Dismissible(
                  key: ValueKey(habit.id),
                  direction: DismissDirection.endToStart,

                  /// 🔴 Swipe background
                  background: Container(
                    padding: const EdgeInsets.only(right: 20),
                    alignment: Alignment.centerRight,
                    color: Colors.red.shade400,
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  /// ✅ CONFIRM BEFORE DELETE
                  confirmDismiss: (_) async {
                    return await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Delete Habit"),
                        content: Text(
                          "Are you sure you want to delete \"${habit.name}\"?",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text("Cancel"),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            onPressed: () => Navigator.pop(context, true),
                            child: const Text("Delete"),
                          ),
                        ],
                      ),
                    );
                  },

                  /// 🧹 ACTUAL DELETE (ONLY AFTER CONFIRM)
                  onDismissed: (_) {
                    provider.deleteHabit(habit.id);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${habit.name} deleted"),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },

                  /// ✨ SUBTLE ANIMATION
                  child: AnimatedOpacity(
                    opacity: 1,
                    duration: const Duration(milliseconds: 300),
                    child: Card(
                      color: CoffeeColors.accent,
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),

                        /// 🏷 HABIT NAME
                        title: Text(
                          habit.name,
                          style: const TextStyle(
                            color: CoffeeColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),

                        /// 📊 COMPLETION %
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: LinearProgressIndicator(
                            value: percent / 100,
                            backgroundColor: CoffeeColors.secondary.withOpacity(
                              0.3,
                            ),
                            valueColor: AlwaysStoppedAnimation(
                              percent >= 70
                                  ? CoffeeColors.success
                                  : CoffeeColors.primary,
                            ),
                          ),
                        ),

                        /// 👉 RIGHT SIDE ACTIONS
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            /// % CHIP
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: percent >= 70
                                    ? CoffeeColors.success
                                    : CoffeeColors.secondary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "$percent%",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),

                            /// ✏️ EDIT
                            IconButton(
                              icon: const Icon(
                                Icons.edit,
                                color: CoffeeColors.primary,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        AddEditHabitScreen(habit: habit),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),

                        /// 👉 OPEN DETAIL (HEAT MAP)
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => HabitDetailScreen(habit: habit),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
