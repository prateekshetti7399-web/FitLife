import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/food_data.dart';
import 'models/food.dart';
import 'models/meal.dart';
import 'services/local_store.dart';
import 'screens/app_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = LocalStore(await SharedPreferences.getInstance());
  runApp(FitLifeApp(store: store));
}

class FitLifeApp extends StatelessWidget {
  final LocalStore store;
  const FitLifeApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitLife',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB9F000)),
        scaffoldBackgroundColor: const Color(0xFFF5F6F2),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
      ),
      home: AppShell(store: store),
    );
  }
}
