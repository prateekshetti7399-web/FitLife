import 'package:flutter/material.dart';
class AiCoachScreen extends StatelessWidget {const AiCoachScreen({super.key});@override Widget build(BuildContext context)=>const Center(child:Padding(padding:EdgeInsets.all(24),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
 Icon(Icons.smart_toy,size:64),
 Text('AI fitness coach',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 SizedBox(height:12),
 Text('Coach chat and personalized AI plans are not connected yet. A secure backend and AI service are required.')
 ])));}
