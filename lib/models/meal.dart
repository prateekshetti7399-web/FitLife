import 'food.dart';

class Meal {
  final Food food;
  final double servings;
  final DateTime addedAt;
  Meal(this.food, this.servings, {DateTime? addedAt})
      : addedAt = addedAt ?? DateTime.now();

  double get calories => food.calories * servings;
  double get protein => food.protein * servings;
  double get carbs => food.carbs * servings;
  double get fat => food.fat * servings;
  double get fibre => food.fibre * servings;

  Map<String, dynamic> toJson() => {
    'name': food.name, 'calories': food.calories, 'protein': food.protein,
    'carbs': food.carbs, 'fat': food.fat, 'fibre': food.fibre,
    'category': food.category, 'servings': servings,
    'addedAt': addedAt.toIso8601String(),
  };

  factory Meal.fromJson(Map<String, dynamic> j) => Meal(
    Food(j['name'], (j['calories'] as num).toDouble(),
      (j['protein'] as num).toDouble(), (j['carbs'] as num).toDouble(),
      (j['fat'] as num).toDouble(), (j['fibre'] as num).toDouble(),
      category: j['category'] ?? 'General'),
    (j['servings'] as num).toDouble(),
    addedAt: DateTime.tryParse(j['addedAt'] ?? '') ?? DateTime.now(),
  );
}
