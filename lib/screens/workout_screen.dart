import 'package:flutter/material.dart';
class WorkoutScreen extends StatefulWidget { const WorkoutScreen({super.key}); @override State<WorkoutScreen> createState()=>_WorkoutScreenState(); }
class _WorkoutScreenState extends State<WorkoutScreen>{
 final items=['10-minute warm-up walk','Bodyweight squats','Wall push-ups','Glute bridges','Plank','Cool-down stretching'];
 final done=<String>{};
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
 const Text('Workout plan',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 const Text('Beginner bodyweight routine. Stop if you feel pain.'),
 for(final x in items) CheckboxListTile(value:done.contains(x),title:Text(x),onChanged:(v)=>setState(()=>v==true?done.add(x):done.remove(x))),
 Text('${done.length} of ${items.length} completed'),
 ]);
}
