import 'package:flutter/material.dart';
import '../services/local_store.dart';

const Color _lime = Color(0xFFB5F000);
const Color _ink = Color(0xFF171719);

class WorkoutScreen extends StatefulWidget {
  final LocalStore store;
  const WorkoutScreen({super.key, required this.store});
  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  final speed = TextEditingController(text: '5');
  final incline = TextEditingController(text: '5');
  final minutes = TextEditingController(text: '20');
  final bodyWeight = TextEditingController(text: '78');
  List<Map<String, dynamic>> history = [];

  final exercises = const [
    {'name':'Dumbbell Bicep Curl','muscle':'Biceps','sets':3,'reps':12,
      'image':'https://images.unsplash.com/photo-1583454110551-21f2fa2afe61?w=900'},
    {'name':'Dumbbell Shoulder Press','muscle':'Shoulders','sets':3,'reps':10,
      'image':'https://images.unsplash.com/photo-1534368270820-9de3d8053204?w=900'},
    {'name':'Dumbbell Lateral Raise','muscle':'Shoulders','sets':3,'reps':12,
      'image':'https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?w=900'},
    {'name':'Goblet Squat','muscle':'Legs','sets':3,'reps':12,
      'image':'https://images.unsplash.com/photo-1566241142559-40e1?w=900'},
    {'name':'Dumbbell Row','muscle':'Back','sets':3,'reps':10,
      'image':'https://images.unsplash.com/photo-1603287681836-b174ce5074c2?w=900'},
    {'name':'Dumbbell Chest Press','muscle':'Chest','sets':3,'reps':10,
      'image':'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=900'},
  ];

  @override
  void initState() {
    super.initState();
    history = widget.store.loadWorkoutHistory();
  }

  @override
  void dispose() {
    speed.dispose(); incline.dispose(); minutes.dispose(); bodyWeight.dispose();
    super.dispose();
  }

  double? get treadmillCalories {
    final v = double.tryParse(speed.text);
    final g = double.tryParse(incline.text);
    final t = double.tryParse(minutes.text);
    final w = double.tryParse(bodyWeight.text);
    if (v == null || g == null || t == null || w == null ||
        v <= 0 || t <= 0 || w <= 0 || g < 0) return null;
    // ACSM walking equation; estimated gross kcal.
    final metersPerMinute = v * 1000 / 60;
    final vo2 = 0.1 * metersPerMinute + 1.8 * metersPerMinute * (g / 100) + 3.5;
    return (vo2 * w / 1000 * 5 * t).clamp(0, 2000);
  }

  Future<void> saveEntry(Map<String, dynamic> item) async {
    setState(() => history = [item, ...history]);
    await widget.store.saveWorkoutHistory(history);
  }

  Future<void> logTreadmill() async {
    final kcal = treadmillCalories;
    if (kcal == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid treadmill details.')));
      return;
    }
    await saveEntry({'type':'Treadmill','details':
      '${speed.text} km/h • ${incline.text}% incline • ${minutes.text} min',
      'calories':kcal.round(),'date':DateTime.now().toIso8601String()});
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Treadmill session saved • ~${kcal.round()} kcal')));
  }

  Future<void> logExercise(Map<String, dynamic> exercise) async {
    final weight = TextEditingController(text: '5');
    final sets = TextEditingController(text: '${exercise['sets']}');
    final reps = TextEditingController(text: '${exercise['reps']}');
    final rest = TextEditingController(text: '60');
    final ok = await showDialog<bool>(context: context, builder: (ctx) =>
      AlertDialog(
        title: Text(exercise['name'] as String),
        content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min,
          children: [
            _field(weight,'Dumbbell weight (kg)'),
            _field(sets,'Sets'),
            _field(reps,'Reps per set'),
            _field(rest,'Rest between sets (seconds)'),
          ])),
        actions: [
          TextButton(onPressed:()=>Navigator.pop(ctx,false),child:const Text('Cancel')),
          ElevatedButton(onPressed:()=>Navigator.pop(ctx,true),child:const Text('Save workout')),
        ],
      ));
    if (ok == true) {
      final w = double.tryParse(weight.text) ?? 0;
      final s = int.tryParse(sets.text) ?? 0;
      final r = int.tryParse(reps.text) ?? 0;
      final restSec = int.tryParse(rest.text) ?? 0;
      if (w <= 0 || s <= 0 || r <= 0) return;
      await saveEntry({'type':'Strength','details':
        '${exercise['name']} • ${w}kg • $s sets × $r reps • ${restSec}s rest',
        'calories':0,'date':DateTime.now().toIso8601String()});
    }
  }

  Widget _field(TextEditingController c, String label) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: TextField(controller:c,keyboardType:const TextInputType.numberWithOptions(decimal:true),
      decoration:InputDecoration(labelText:label,border:const OutlineInputBorder())));

  Widget _section(String title, String subtitle, Widget child) => Container(
    margin: const EdgeInsets.only(bottom: 18), padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(22)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
      Text(title,style:const TextStyle(fontSize:19,fontWeight:FontWeight.bold,color:_ink)),
      const SizedBox(height:4),
      Text(subtitle,style:const TextStyle(color:Colors.black54,fontSize:12)),
      const SizedBox(height:16), child,
    ]));

  @override
  Widget build(BuildContext context) {
    final kcal = treadmillCalories;
    return Container(color:const Color(0xFFF3F4EF),child:ListView(
      padding:const EdgeInsets.all(16),children:[
        Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(
          color:_ink,borderRadius:BorderRadius.circular(24)),
          child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            Text('GYM & WORKOUT',style:TextStyle(color:_lime,letterSpacing:2,fontWeight:FontWeight.bold)),
            SizedBox(height:8),Text('Train. Track. Improve.',style:TextStyle(color:Colors.white,fontSize:25,fontWeight:FontWeight.bold)),
            SizedBox(height:5),Text('Log cardio and strength sessions in one place.',style:TextStyle(color:Colors.white70)),
          ])),
        const SizedBox(height:18),
        _section('Treadmill calorie calculator',
          'Enter your speed, incline, time and body weight.',
          Column(children:[
            Row(children:[
              Expanded(child:_field(speed,'Speed (km/h)')),
              const SizedBox(width:10),Expanded(child:_field(incline,'Incline (%)')),
            ]),
            Row(children:[
              Expanded(child:_field(minutes,'Time (minutes)')),
              const SizedBox(width:10),Expanded(child:_field(bodyWeight,'Weight (kg)')),
            ]),
            Container(width:double.infinity,padding:const EdgeInsets.all(15),
              decoration:BoxDecoration(color:_lime.withValues(alpha:.22),borderRadius:BorderRadius.circular(15)),
              child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                const Text('ESTIMATED CALORIES BURNED',style:TextStyle(fontSize:11,fontWeight:FontWeight.bold,letterSpacing:1)),
                const SizedBox(height:5),
                Text(kcal == null ? '-- kcal' : '~${kcal.round()} kcal',
                  style:const TextStyle(fontSize:27,fontWeight:FontWeight.bold,color:_ink)),
                const Text('Estimate only. Actual burn varies with fitness, treadmill calibration and handrail use.',
                  style:TextStyle(fontSize:10,color:Colors.black54)),
              ])),
            const SizedBox(height:12),
            SizedBox(width:double.infinity,child:ElevatedButton.icon(
              style:ElevatedButton.styleFrom(backgroundColor:_ink,foregroundColor:_lime,padding:const EdgeInsets.all(15)),
              onPressed:logTreadmill,icon:const Icon(Icons.save),label:const Text('SAVE TREADMILL SESSION'))),
          ])),
        _section('Exercise library','Choose an exercise to record your dumbbell weight, sets, reps and rest.',
          Column(children:exercises.map((e) => Container(
            margin:const EdgeInsets.only(bottom:12),clipBehavior:Clip.antiAlias,
            decoration:BoxDecoration(color:const Color(0xFFF5F6F2),borderRadius:BorderRadius.circular(16)),
            child:Row(children:[
              SizedBox(width:112,height:104,child:Image.network(e['image'] as String,fit:BoxFit.cover,
                errorBuilder:(_,__,___)=>Container(color:_ink,child:const Icon(Icons.fitness_center,color:_lime,size:38)))),
              Expanded(child:Padding(padding:const EdgeInsets.all(12),child:Column(
                crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(e['name'] as String,style:const TextStyle(fontWeight:FontWeight.bold)),
                  Text(e['muscle'] as String,style:const TextStyle(color:Colors.black54,fontSize:12)),
                  const SizedBox(height:7),
                  Text('Suggested: ${e['sets']} sets × ${e['reps']} reps',
                    style:const TextStyle(fontSize:11)),
                  const SizedBox(height:7),
                  SizedBox(height:32,child:ElevatedButton(
                    style:ElevatedButton.styleFrom(backgroundColor:_ink,foregroundColor:_lime,
                      padding:const EdgeInsets.symmetric(horizontal:14)),
                    onPressed:()=>logExercise(e),child:const Text('LOG EXERCISE'))),
                ]))),
            ]))).toList())),
        _section('Workout history','Your saved treadmill and strength sessions.',
          history.isEmpty ? const Text('No workouts logged yet. Start with a treadmill or dumbbell session.')
            : Column(children:history.take(20).map((e) => ListTile(
              contentPadding:EdgeInsets.zero,
              leading:CircleAvatar(backgroundColor:_lime,child:Icon(
                e['type']=='Treadmill'?Icons.directions_run:Icons.fitness_center,color:_ink)),
              title:Text(e['type'] as String,style:const TextStyle(fontWeight:FontWeight.bold)),
              subtitle:Text(e['details'] as String),
              trailing:e['calories']==0?null:Text('${e['calories']} kcal'),
            )).toList())),
        const Padding(padding:EdgeInsets.only(bottom:20),child:Text(
          'Begin with manageable weights and controlled form. Stop if you feel pain. Exercise images require an internet connection.',
          style:TextStyle(color:Colors.black54,fontSize:11))),
      ]));
  }
}
