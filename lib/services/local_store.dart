import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class LocalStore {
  final SharedPreferences prefs;
  LocalStore(this.prefs);

  List<Meal> loadMeals() {
    final raw = prefs.getString('meals');
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => Meal.fromJson(Map<String, dynamic>.from(e))).toList();
    } catch (_) { return []; }
  }

  Future<void> saveMeals(List<Meal> meals) async {
    await prefs.setString('meals', jsonEncode(meals.map((e) => e.toJson()).toList()));
  }

  List<Map<String, dynamic>> loadWorkoutHistory() {
    final raw = prefs.getString('workout_history');
    if (raw == null) return [];
    try {
      return (jsonDecode(raw) as List)
          .map((e) => Map<String, dynamic>.from(e as Map)).toList();
    } catch (_) { return []; }
  }

  Future<void> saveWorkoutHistory(List<Map<String, dynamic>> entries) async {
    await prefs.setString('workout_history', jsonEncode(entries));
  }

  double loadWater() => prefs.getDouble('water') ?? 0;
  Future<void> saveWater(double value) => prefs.setDouble('water', value);
  List<double> loadWeights() => (prefs.getStringList('weights') ?? [])
      .map((e) => double.tryParse(e) ?? 0).toList();
  Future<void> saveWeights(List<double> values) =>
      prefs.setStringList('weights', values.map((e) => e.toString()).toList());
}
