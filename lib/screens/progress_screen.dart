import 'package:flutter/material.dart';
import '../services/local_store.dart';
class ProgressScreen extends StatefulWidget {final LocalStore store;const ProgressScreen({super.key,required this.store});@override State<ProgressScreen> createState()=>_ProgressScreenState();}
class _ProgressScreenState extends State<ProgressScreen>{
 late List<double> weights;final c=TextEditingController();
 @override void initState(){super.initState();weights=widget.store.loadWeights();}
 @override void dispose(){c.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
 const Text('Weight progress',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 TextField(controller:c,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Enter weight in kg')),
 FilledButton(onPressed:()async{final v=double.tryParse(c.text);if(v==null||v<=0)return;setState(()=>weights.add(v));c.clear();await widget.store.saveWeights(weights);},child:const Text('Save weight')),
 for(int i=0;i<weights.length;i++) ListTile(title:Text('Entry ${i+1}'),trailing:Text('${weights[i]} kg')),
 ]);
}
