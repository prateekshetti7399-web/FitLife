import 'package:flutter/material.dart';
class ScannerScreen extends StatelessWidget {const ScannerScreen({super.key});@override Widget build(BuildContext context)=>Center(child:Padding(padding:const EdgeInsets.all(24),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
 const Icon(Icons.camera_alt,size:64),
 const Text('AI food scanner',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 const SizedBox(height:12),
 const Text('Camera scanning is not connected yet. It needs camera permissions, an image upload flow, and a secure AI backend.'),
 ])));}
