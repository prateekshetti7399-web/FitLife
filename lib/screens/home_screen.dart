
import 'package:flutter/material.dart';
import '../services/local_store.dart';
import '../models/meal.dart';

class HomeScreen extends StatefulWidget {
  final LocalStore store;
  final ValueChanged<int> go;

  const HomeScreen({
    super.key,
    required this.store,
    required this.go,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double currentWeight = 0;
  double targetWeight = 0;
  int sleepHours = 0;

  static const Color black = Color(0xFF191919);
  static const Color green = Color(0xFF9BE000);
  static const Color background = Color(0xFFF7F7F7);
  static const Color grey = Color(0xFFEFEFEF);

  @override
  Widget build(BuildContext context) {
    final meals = widget.store.loadMeals();
    final calories = meals.fold<double>(
      0,
      (sum, meal) => sum + meal.calories,
    );

    return Container(
      color: background,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 25),
          children: [
            // HEADER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'YOUR FITNESS JOURNEY',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 2,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Hello, Prateek',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        color: black,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: black,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    color: green,
                    size: 27,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // WEIGHT CARDS
            Row(
              children: [
                Expanded(
                  child: _weightCard(
                    'CURRENT WEIGHT',
                    currentWeight,
                    black,
                    Colors.white,
                    false,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _weightCard(
                    'TARGET WEIGHT',
                    targetWeight,
                    green,
                    black,
                    true,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // MEAL SCANNER
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFD6F19B),
                borderRadius: BorderRadius.circular(27),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.center_focus_strong,
                    size: 30,
                    color: black,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Snap your meal',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Get calories and macros from your food photo.',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton.icon(
                    onPressed: () => widget.go(2),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('SCAN NOW'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: black,
                      foregroundColor: green,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // CALORIE CARD
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'DAILY CALORIES',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.5,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        '${calories.round()} / 1800 kcal',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: (calories / 1800).clamp(0.0, 1.0),
                      minHeight: 10,
                      backgroundColor: grey,
                      color: green,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Keep moving towards your daily nutrition goal.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  _actionButton(
                    'Open food calculator',
                    Icons.restaurant,
                    () => widget.go(3),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),

            // DIET COMPLIANCE
            _sectionCard(
              child: Row(
                children: [
                  Container(
                    height: 75,
                    width: 75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: green, width: 8),
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: black,
                    ),
                  ),
                  const SizedBox(width: 18),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DIET COMPLIANCE',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.2,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Your nutrition journey',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),

            // SLEEP TRACKER
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'SLEEP TRACKER',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.5,
                          color: Colors.grey,
                        ),
                      ),
                      const Icon(Icons.nightlight_round),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'How did you sleep last night?',
                    style: TextStyle(fontSize: 19),
                  ),
                  const SizedBox(height: 17),
                  Row(
                    children: [5, 6, 7, 8].map((hours) {
                      final selected = sleepHours == hours;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                sleepHours = hours;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 15,
                              ),
                              decoration: BoxDecoration(
                                color: selected ? green : background,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                hours == 8 ? '8+' : '$hours h',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  if (sleepHours > 0) ...[
                    const SizedBox(height: 12),
                    Text('Sleep recorded: $sleepHours hours'),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 17),

            // WEEKLY SNAPSHOT
            _sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'WEEKLY SNAPSHOT',
                        style: TextStyle(
                          fontSize: 12,
                          letterSpacing: 1.3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.calendar_month),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: List.generate(7, (index) {
                      return Expanded(
                        child: Container(
                          height: 9,
                          margin: const EdgeInsets.only(right: 5),
                          decoration: BoxDecoration(
                            color: index == 0 ? green : grey,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 17),
                  const Text(
                    'Your weight, workouts, diet, sleep and recovery for the week.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _actionButton(
                    'View progress',
                    Icons.trending_up,
                    () => widget.go(5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // WORKOUT SHORTCUT
            _actionButton(
              'Explore workout plans',
              Icons.fitness_center,
              () => widget.go(1),
            ),

            const SizedBox(height: 12),

            // WATER SHORTCUT
            _actionButton(
              'Track your water',
              Icons.water_drop,
              () => widget.go(6),
            ),

            const SizedBox(height: 12),

            // AI COACH
            _actionButton(
              'Talk to AI fitness coach',
              Icons.smart_toy,
              () => widget.go(7),
            ),
          ],
        ),
      ),
    );
  }

  Widget _weightCard(
    String title,
    double weight,
    Color color,
    Color textColor,
    bool target,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      height: 160,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    color: textColor.withValues(alpha: 0.65),
                    fontSize: 10,
                    letterSpacing: 1,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _editWeight(target),
                child: Icon(
                  target ? Icons.edit : Icons.add_circle,
                  color: textColor,
                  size: 23,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            weight == 0 ? '-- kg' : '${weight.toStringAsFixed(1)} kg',
            style: TextStyle(
              color: textColor,
              fontSize: 25,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            weight == 0 ? 'ADD YOUR WEIGHT' : 'TRACK YOUR GOAL',
            style: TextStyle(
              color: textColor.withValues(alpha: 0.65),
              fontSize: 9,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  void _editWeight(bool target) {
    final controller = TextEditingController(
      text: (target ? targetWeight : currentWeight) == 0
          ? ''
          : (target ? targetWeight : currentWeight).toString(),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(target ? 'Set target weight' : 'Update current weight'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          decoration: const InputDecoration(
            hintText: 'Weight in kg',
            suffixText: 'kg',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = double.tryParse(controller.text);
              if (value != null && value > 0) {
                setState(() {
                  if (target) {
                    targetWeight = value;
                  } else {
                    currentWeight = value;
                  }
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _actionButton(
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Icon(icon, color: black),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
