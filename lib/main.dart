import 'package:flutter/material.dart';
import 'package:habit_tracker/core/constants.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'data/models/habit_model.dart';
import 'presentation/providers/habit_provider.dart';
import 'presentation/screens/habit_list_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(HabitModelAdapter());
  await Hive.openBox<HabitModel>('habits');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HabitProvider()..loadHabits(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: CoffeeColors.background,
          primaryColor: CoffeeColors.primary,

          appBarTheme: const AppBarTheme(
            backgroundColor: CoffeeColors.primary,
            foregroundColor: Colors.white,
            elevation: 2,
          ),

          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: CoffeeColors.primary,
            foregroundColor: Colors.white,
          ),

          checkboxTheme: CheckboxThemeData(
            fillColor: WidgetStateProperty.all(CoffeeColors.primary),
          ),

          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: CoffeeColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        home: const HabitListScreen(),
      ),
    );
  }
}
