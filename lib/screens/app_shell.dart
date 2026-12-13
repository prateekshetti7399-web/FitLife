import 'package:flutter/material.dart';
import '../services/local_store.dart';
import 'home_screen.dart';
import 'food_calculator_screen.dart';
import 'nutrition_screen.dart';
import 'workout_screen.dart';
import 'progress_screen.dart';
import 'scanner_screen.dart';
import 'water_screen.dart';
import 'ai_coach_screen.dart';

class AppShell extends StatefulWidget {
  final LocalStore store;
  const AppShell({super.key, required this.store});
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(store: widget.store, go: (i) => setState(() => index = i)),
      WorkoutScreen(),
      FoodCalculatorScreen(store: widget.store),
      NutritionScreen(store: widget.store),
      ProgressScreen(store: widget.store),
      ScannerScreen(),
      WaterScreen(store: widget.store),
      AiCoachScreen(),
    ];
    const labels = ['Home','Workout','Food','Nutrition','Progress','Scanner','Water','AI Coach'];
    const icons = [Icons.home,Icons.fitness_center,Icons.restaurant,Icons.pie_chart,
      Icons.show_chart,Icons.camera_alt,Icons.water_drop,Icons.smart_toy];
    return Scaffold(
      appBar: AppBar(title: const Text('FitLife', style: TextStyle(fontWeight: FontWeight.bold))),
      drawer: Drawer(child: ListView(children: [
        const DrawerHeader(child: Text('FitLife', style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold))),
        for (int i=0;i<labels.length;i++)
          ListTile(leading: Icon(icons[i]), title: Text(labels[i]),
            onTap: () { setState(() => index=i); Navigator.pop(context); }),
      ])),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index < 5 ? index : 0,
        onDestinationSelected: (i) => setState(() => index=i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label:'Home'),
          NavigationDestination(icon: Icon(Icons.fitness_center), label:'Workout'),
          NavigationDestination(icon: Icon(Icons.restaurant), label:'Food'),
          NavigationDestination(icon: Icon(Icons.pie_chart), label:'Nutrition'),
          NavigationDestination(icon: Icon(Icons.show_chart), label:'Progress'),
        ],
      ),
    );
  }
}
