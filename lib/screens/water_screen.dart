import 'package:flutter/material.dart';
import '../services/local_store.dart';
class WaterScreen extends StatefulWidget {final LocalStore store;const WaterScreen({super.key,required this.store});@override State<WaterScreen> createState()=>_WaterScreenState();}
class _WaterScreenState extends State<WaterScreen>{
 late double water;
 @override void initState(){super.initState();water=widget.store.loadWater();}
 Future<void> add(double v)async{setState(()=>water=(water+v).clamp(0,10));await widget.store.saveWater(water);}
 @override Widget build(BuildContext context)=>Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
 const Icon(Icons.water_drop,size:60,color:Colors.blue),
 const Text('Water tracker',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 Text('${water.toStringAsFixed(1)} litres',style:const TextStyle(fontSize:32)),
 const Text('Daily goal: 2.5 litres'),
 Wrap(spacing:10,children:[FilledButton(onPressed:()=>add(.25),child:const Text('+250 ml')),FilledButton(onPressed:()=>add(.5),child:const Text('+500 ml')),OutlinedButton(onPressed:()async{setState(()=>water=0);await widget.store.saveWater(0);},child:const Text('Reset'))])
 ]));
}
