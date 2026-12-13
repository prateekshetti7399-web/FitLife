import 'package:flutter/material.dart';
import '../services/local_store.dart';
import '../models/meal.dart';

class HomeScreen extends StatefulWidget {
  final LocalStore store; final ValueChanged<int> go;
  const HomeScreen({super.key, required this.store, required this.go});
  @override State<HomeScreen> createState()=>_HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  late List<Meal> meals;
  @override void initState(){super.initState(); meals=widget.store.loadMeals();}
  @override Widget build(BuildContext context){
    final kcal=meals.fold<double>(0,(s,m)=>s+m.calories);
    return ListView(padding:const EdgeInsets.all(18),children:[
      const Text('Hello! Your fitness journey starts here.',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
      const SizedBox(height:18),
      Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('Calories today'),Text('${kcal.round()} / 1800 kcal',style:const TextStyle(fontSize:28,fontWeight:FontWeight.bold)),
        LinearProgressIndicator(value:(kcal/1800).clamp(0,1)),
      ]))),
      for(final item in [('Food calculator',2,Icons.restaurant),('Workout plan',1,Icons.fitness_center),('Water tracker',6,Icons.water_drop),('AI coach',7,Icons.smart_toy)])
        Card(child:ListTile(leading:Icon(item.$3),title:Text(item.$1),trailing:const Icon(Icons.chevron_right),onTap:()=>widget.go(item.$2))),
    ]);
  }
}
