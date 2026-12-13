import 'package:flutter/material.dart';
import '../services/local_store.dart';
import '../models/meal.dart';

class NutritionScreen extends StatelessWidget {
 final LocalStore store; const NutritionScreen({super.key,required this.store});
 @override Widget build(BuildContext context){
  final meals=store.loadMeals();
  double sum(double Function(Meal) f)=>meals.fold(0,(s,m)=>s+f(m));
  final rows={'Calories':'${sum((m)=>m.calories).round()} kcal','Protein':'${sum((m)=>m.protein).toStringAsFixed(1)} g','Carbs':'${sum((m)=>m.carbs).toStringAsFixed(1)} g','Fat':'${sum((m)=>m.fat).toStringAsFixed(1)} g','Fibre':'${sum((m)=>m.fibre).toStringAsFixed(1)} g'};
  return ListView(padding:const EdgeInsets.all(16),children:[
   const Text('Daily nutrition report',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
   for(final e in rows.entries) Card(child:ListTile(title:Text(e.key),trailing:Text(e.value,style:const TextStyle(fontWeight:FontWeight.bold)))),
   const Text('Values are estimates based on the selected food servings.'),
  ]);
 }
}
