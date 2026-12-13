import 'package:flutter/material.dart';

import '../services/local_store.dart';
import 'home_screen.dart';
import 'workout_screen.dart';
import 'food_calculator_screen.dart';
import 'nutrition_screen.dart';
import 'progress_screen.dart';
import 'scanner_screen.dart';
import 'water_screen.dart';
import 'ai_coach_screen.dart';

const Color neon = Color(0xFFB5F000);
const Color dark = Color(0xFF171719);
const Color pageBg = Color(0xFFF7F7F7);

class AppShell extends StatefulWidget {
  final LocalStore store;
  const AppShell({super.key, required this.store});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;

  late final List<Widget> pages = [
    HomeScreen(store: widget.store, go: goToPage),                 // 0
    const WorkoutScreen(),                                        // 1
    FoodCalculatorScreen(store: widget.store),                    // 2
    NutritionScreen(store: widget.store),                         // 3
    ProgressScreen(store: widget.store),                          // 4
    const ScannerScreen(),                                        // 5
    WaterScreen(store: widget.store),                             // 6
    const AiCoachScreen(),                                        // 7
  ];

  final List<String> menuLabels = const [
    'Home',
    'Workout',
    'Food Calculator',
    'Nutrition',
    'Progress',
    'Food Scanner',
    'Water Tracker',
    'AI Coach',
  ];

  final List<IconData> menuIcons = const [
    Icons.home_rounded,
    Icons.fitness_center_rounded,
    Icons.restaurant_rounded,
    Icons.pie_chart_rounded,
    Icons.show_chart_rounded,
    Icons.camera_alt_rounded,
    Icons.water_drop_rounded,
    Icons.smart_toy_rounded,
  ];

  void goToPage(int page) {
    if (page < 0 || page >= pages.length) return;
    setState(() => index = page);
  }

  void openDrawerPage(int page) {
    goToPage(page);
    Navigator.pop(context);
  }

  Widget navItem(IconData icon, String label, int page) {
    final selected = index == page;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: () => goToPage(page),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: selected ? neon : Colors.white60),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                letterSpacing: 0.4,
                color: selected ? neon : Colors.white60,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      appBar: AppBar(
        backgroundColor: pageBg,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'FitLife',
          style: TextStyle(
            color: dark,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: dark),
      ),
      drawer: Drawer(
        backgroundColor: pageBg,
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const Padding(
                padding: EdgeInsets.all(22),
                child: Text(
                  'FITLIFE',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
              for (int i = 0; i < menuLabels.length; i++)
                ListTile(
                  leading: Icon(menuIcons[i], color: dark),
                  title: Text(menuLabels[i]),
                  selected: index == i,
                  onTap: () => openDrawerPage(i),
                ),
            ],
          ),
        ),
      ),
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 76,
          margin: const EdgeInsets.fromLTRB(14, 5, 14, 9),
          padding: const EdgeInsets.symmetric(horizontal: 7),
          decoration: BoxDecoration(
            color: dark,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Row(
            children: [
              navItem(Icons.home_outlined, 'HOME', 0),
              navItem(Icons.fitness_center, 'WORKOUT', 1),
              Expanded(
                child: Center(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(40),
                    onTap: () => goToPage(2),
                    child: Container(
                      height: 56,
                      width: 56,
                      decoration: BoxDecoration(
                        color: index == 2 ? neon : const Color(0xFFE1E5EB),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.restaurant_menu,
                        color: dark,
                        size: 27,
                      ),
                    ),
                  ),
                ),
              ),
              navItem(Icons.pie_chart_outline, 'NUTRITION', 3),
              navItem(Icons.show_chart, 'PROGRESS', 4),
            ],
          ),
        ),
      ),
    );
  }
}
