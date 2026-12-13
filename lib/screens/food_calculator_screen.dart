import 'package:flutter/material.dart';
import '../data/food_data.dart';
import '../models/food.dart';
import '../models/meal.dart';
import '../services/local_store.dart';

class FoodCalculatorScreen extends StatefulWidget {
 final LocalStore store; const FoodCalculatorScreen({super.key,required this.store});
 @override State<FoodCalculatorScreen> createState()=>_FoodCalculatorScreenState();
}
class _FoodCalculatorScreenState extends State<FoodCalculatorScreen>{
 late List<Meal> meals; Food selected=foods.first; String query=''; final qty=TextEditingController(text:'1');
 @override void initState(){super.initState();meals=widget.store.loadMeals();}
 @override void dispose(){qty.dispose();super.dispose();}
 @override Widget build(BuildContext context){
  final results=foods.where((f)=>f.name.toLowerCase().contains(query.toLowerCase())).toList();
  final n=double.tryParse(qty.text)??1;
  return ListView(padding:const EdgeInsets.all(16),children:[
   const Text('Food calculator',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
   TextField(decoration:const InputDecoration(hintText:'Search food',prefixIcon:Icon(Icons.search)),onChanged:(v)=>setState(()=>query=v)),
   const SizedBox(height:8),
   for(final f in results.take(60)) ListTile(title:Text(f.name),subtitle:Text('${f.calories.round()} kcal / serving'),trailing:Icon(selected==f?Icons.check_circle:Icons.add),onTap:()=>setState(()=>selected=f)),
   TextField(controller:qty,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Servings'),onChanged:(_)=>setState((){})),
   Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text('${(selected.calories*n).round()} kcal',style:const TextStyle(fontSize:28,fontWeight:FontWeight.bold)),
    Text('Protein ${(selected.protein*n).toStringAsFixed(1)} g • Carbs ${(selected.carbs*n).toStringAsFixed(1)} g'),
    Text('Fat ${(selected.fat*n).toStringAsFixed(1)} g • Fibre ${(selected.fibre*n).toStringAsFixed(1)} g'),
   ]))),
   FilledButton(onPressed:()async{if(n<=0)return;setState(()=>meals.add(Meal(selected,n)));await widget.store.saveMeals(meals);},child:const Text('Add to food diary')),
   const Text('Today’s food diary',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),
   for(int i=0;i<meals.length;i++) ListTile(title:Text(meals[i].food.name),subtitle:Text('${meals[i].servings} servings'),trailing:Text('${meals[i].calories.round()} kcal'),onLongPress:()async{setState(()=>meals.removeAt(i));await widget.store.saveMeals(meals);}),
  ]);
 }
}
