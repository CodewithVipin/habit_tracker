import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/habit_model.dart';
import '../providers/habit_provider.dart';

class AddEditHabitScreen extends StatefulWidget {
  final HabitModel? habit; // null = add, not null = edit

  const AddEditHabitScreen({super.key, this.habit});

  @override
  State<AddEditHabitScreen> createState() => _AddEditHabitScreenState();
}

class _AddEditHabitScreenState extends State<AddEditHabitScreen> {
  late TextEditingController _controller;
  bool isEditMode = false;

  @override
  void initState() {
    super.initState();
    isEditMode = widget.habit != null;
    _controller = TextEditingController(
      text: isEditMode ? widget.habit!.name : '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveHabit() {
    final text = _controller.text.trim();

    if (text.isEmpty) return;

    final provider = context.read<HabitProvider>();

    if (isEditMode) {
      widget.habit!.name = text;
      provider.updateHabit(widget.habit!);
    } else {
      provider.addHabit(text);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isEditMode ? 'Edit Habit' : 'Add Habit')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Habit name',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _saveHabit(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveHabit,
                child: Text(isEditMode ? 'Update Habit' : 'Add Habit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
