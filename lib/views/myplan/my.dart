import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';

// --- Helper for Alpha ---
int _alphaFromOpacity(double opacity) => (opacity * 255).round();

// --- Models ---
class ActivityLog {
  final String timeRange;
  final String duration;
  final String distance;
  final String improvement;
  final DateTime date;

  ActivityLog({
    required this.timeRange,
    required this.duration,
    required this.distance,
    required this.improvement,
    required this.date,
  });
}

class FoodItem {
  final String name;
  final String description;
  final String calories;
  final String imageUrl;
  final String mealType;

  FoodItem({
    required this.name,
    required this.description,
    required this.calories,
    required this.imageUrl,
    required this.mealType,
  });
}

class WaterIntake {
  final int amount;
  final String time;
  final bool isCompleted;

  WaterIntake({
    required this.amount,
    required this.time,
    this.isCompleted = false,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: MY PLAN SCREEN (MAIN)
// ---------------------------------------------------------------------------

class MyPlanScreen extends StatelessWidget {
  const MyPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('My Plan', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.calendar, color: Colors.orange, size: 18),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ActivityCalendarScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Daily Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const StatisticsScreen()),
                    );
                  },
                  child: const Text('Statistics', style: TextStyle(color: Colors.blue)),
                ),
              ],
            ).animate().fadeIn(),

            GridView.count(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.3,
              children: [
                _buildStatCard('Calories', '720', 'Kcal', FontAwesomeIcons.fire, Colors.orange, 0, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CaloriesDetailsScreen()));
                }),
                _buildStatCard('Steps', '1000', 'Steps', FontAwesomeIcons.personWalking, Colors.deepPurpleAccent, 1, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const StepsDetailsScreen()));
                }),
                _buildStatCard('Sleep', '6 hr', 'Hours', FontAwesomeIcons.moon, Colors.green, 2, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SleepDetailsScreen()));
                }),
                _buildStatCard('Water', '2 lits', 'Liters', FontAwesomeIcons.droplet, Colors.blue, 3, () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const WaterDetailsScreen()));
                }),
              ],
            ),

            const SizedBox(height: 20),
            const Text('Goal In Progress', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WorkoutDetailsScreen()),
                );
              },
              child: _buildGoalCard().animate().slideY(begin: 0.2),
            ),

            const SizedBox(height: 20),
            const Text('Recent Activities', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)).animate().fadeIn(delay: 500.ms),
            const SizedBox(height: 10),
            _buildRecentActivity('Morning Walk', '30 min', '2.5 km', '150 kcal', 0),
            _buildRecentActivity('Evening Run', '45 min', '5.2 km', '320 kcal', 1),
            _buildRecentActivity('Yoga Session', '20 min', '0 km', '80 kcal', 2),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String unit, IconData icon, Color color, int index, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withAlpha(_alphaFromOpacity(0.1)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
                Icon(icon, color: color, size: 16),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Text(unit, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ).animate().scale(delay: (index * 100).ms),
    );
  }

  Widget _buildGoalCard() {
    return Container(
      padding: const EdgeInsets.all(9),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              'https://plus.unsplash.com/premium_photo-1661513648856-e0ed46966643?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          const Text('Body Building', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text('Full body workout', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildTag(FontAwesomeIcons.clock, '35 min', Colors.green),
              const SizedBox(width: 10),
              _buildTag(FontAwesomeIcons.fire, '120 cal', Colors.orange),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: 0.6,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation(Colors.green),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildRecentActivity(String name, String duration, String distance, String calories, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(FontAwesomeIcons.personWalking, color: Colors.orange, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('$duration • $distance', style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(calories, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
        ],
      ),
    ).animate().fadeIn(delay: (600 + index * 50).ms).slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: STEPS DETAILS SCREEN
// ---------------------------------------------------------------------------

class StepsDetailsScreen extends StatefulWidget {
  const StepsDetailsScreen({super.key});

  @override
  State<StepsDetailsScreen> createState() => _StepsDetailsScreenState();
}

class _StepsDetailsScreenState extends State<StepsDetailsScreen> {
  final List<ActivityLog> logs = [
    ActivityLog(
      timeRange: '6am-7am',
      duration: '2h 30min',
      distance: '20.6km',
      improvement: '+35',
      date: DateTime.now(),
    ),
    ActivityLog(
      timeRange: '10pm-11pm',
      duration: '1h 10min',
      distance: '8.8km',
      improvement: '+46',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ActivityLog(
      timeRange: '7am-8am',
      duration: '1h 45min',
      distance: '12.5km',
      improvement: '+28',
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Steps Details', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.chartLine, size: 18, color: Colors.deepPurpleAccent),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StepsChartScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Great Work!', style: TextStyle(color: Colors.grey)),
            const Text('Your Daily Tasks\nAlmost Done!', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),

            // Circular Progress
            SizedBox(
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      value: 0.76,
                      strokeWidth: 12,
                      backgroundColor: Colors.deepPurple.withAlpha(_alphaFromOpacity(0.1)),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.deepPurpleAccent),
                    ).animate().rotate(duration: 1.seconds),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(FontAwesomeIcons.personWalking, color: Colors.deepPurpleAccent),
                      const Text('768', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                      const Text('Steps', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ActivityHistoryScreen()),
                    );
                  },
                  child: const Text('View All', style: TextStyle(color: Colors.deepPurpleAccent)),
                ),
              ],
            ),
            const SizedBox(height: 15),
            ...logs.take(2).map((log) => _buildActivityRow(log)),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddActivityScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Add Activity', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityRow(ActivityLog log) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          const Icon(FontAwesomeIcons.personWalking, size: 18, color: Colors.deepPurpleAccent),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(log.timeRange, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 4),
                Text(log.duration, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Improvement ${log.improvement}', style: const TextStyle(color: Colors.green, fontSize: 12)),
              const SizedBox(height: 4),
              Text(log.distance, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    ).animate().slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: CALORIES DETAILS SCREEN
// ---------------------------------------------------------------------------

class CaloriesDetailsScreen extends StatefulWidget {
  const CaloriesDetailsScreen({super.key});

  @override
  State<CaloriesDetailsScreen> createState() => _CaloriesDetailsScreenState();
}

class _CaloriesDetailsScreenState extends State<CaloriesDetailsScreen> {
  final List<FoodItem> breakfastItems = [
    FoodItem(
      name: 'Apple',
      description: '2 apple in a day',
      calories: '40 Calories In',
      imageUrl: 'https://randomuser.me/api/portraits/men/11.jpg',
      mealType: 'Breakfast',
    ),
    FoodItem(
      name: 'Chicken',
      description: '500g chicken in a day',
      calories: '140 Calories In',
      imageUrl: 'https://randomuser.me/api/portraits/men/12.jpg',
      mealType: 'Breakfast',
    ),
  ];

  final List<FoodItem> lunchItems = [
    FoodItem(
      name: 'Salad',
      description: 'Fresh garden salad',
      calories: '120 Calories In',
      imageUrl: 'https://randomuser.me/api/portraits/men/13.jpg',
      mealType: 'Lunch',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Calories Details', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.penToSquare, size: 18, color: Colors.orange),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddFoodScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Keep Going!', style: TextStyle(color: Colors.grey)),
            const Text('You Have To Eat\nMore Calories!', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),

            // Progress Indicator
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 160,
                  height: 160,
                  child: CircularProgressIndicator(
                    value: 0.15,
                    strokeWidth: 10,
                    backgroundColor: Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(FontAwesomeIcons.fire, color: Colors.orange),
                    const Text('156', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    const Text('Calories', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ).animate().scale(),

            const SizedBox(height: 40),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NutrientWidget('Carbs', '100g', '32%', Colors.purple),
                _NutrientWidget('Fat', '100g', '26%', Colors.orange),
                _NutrientWidget('Protein', '100g', '28%', Colors.blue),
              ],
            ),

            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Breakfast', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddFoodScreen()),
                    );
                  },
                  child: const Text('Add', style: TextStyle(color: Colors.orange)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...breakfastItems.map((item) => GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FoodDetailScreen(foodItem: item),
                  ),
                );
              },
              child: _buildFoodItem(item),
            )),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Lunch', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddFoodScreen()),
                    );
                  },
                  child: const Text('Add', style: TextStyle(color: Colors.orange)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...lunchItems.map((item) => GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FoodDetailScreen(foodItem: item),
                  ),
                );
              },
              child: _buildFoodItem(item),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodItem(FoodItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.02)), blurRadius: 5)],
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundImage: NetworkImage(item.imageUrl), radius: 25),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(item.description, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(item.calories, style: const TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

class _NutrientWidget extends StatelessWidget {
  final String label, amount, percent;
  final Color color;
  const _NutrientWidget(this.label, this.amount, this.percent, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(amount, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Container(
          height: 4,
          width: 40,
          decoration: BoxDecoration(
            color: color.withAlpha(_alphaFromOpacity(0.2)),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: double.parse(percent.replaceAll('%', '')) / 100,
            child: Container(color: color),
          ),
        ),
        const SizedBox(height: 5),
        Text(percent, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: SLEEP DETAILS SCREEN
// ---------------------------------------------------------------------------

class SleepDetailsScreen extends StatelessWidget {
  const SleepDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Sleep Details', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Rest Well!', style: TextStyle(color: Colors.grey)),
            const Text('Your Sleep Quality\nAnalysis', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.withAlpha(_alphaFromOpacity(0.1)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text('Duration', style: TextStyle(color: Colors.grey)),
                      const Text('6h 30m', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Container(height: 40, width: 1, color: Colors.grey.withAlpha(_alphaFromOpacity(0.3))),
                  Column(
                    children: [
                      const Text('Deep Sleep', style: TextStyle(color: Colors.grey)),
                      const Text('2h 45m', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 30),
            const Text('Sleep Schedule', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            _buildSleepRow('Bedtime', '10:30 PM', 'Good'),
            _buildSleepRow('Wake up', '6:00 AM', 'On time'),
            _buildSleepRow('Quality', '85%', 'Excellent'),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SleepChartScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('View Sleep History', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }

  Widget _buildSleepRow(String label, String value, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Text(value, style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              status,
              style: const TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: WATER DETAILS SCREEN
// ---------------------------------------------------------------------------

class WaterDetailsScreen extends StatefulWidget {
  const WaterDetailsScreen({super.key});

  @override
  State<WaterDetailsScreen> createState() => _WaterDetailsScreenState();
}

class _WaterDetailsScreenState extends State<WaterDetailsScreen> {
  int _currentIntake = 1500;
  final int _targetIntake = 2000;
  final List<WaterIntake> _intakes = [
    WaterIntake(amount: 250, time: '08:00 AM', isCompleted: true),
    WaterIntake(amount: 250, time: '10:30 AM', isCompleted: true),
    WaterIntake(amount: 500, time: '01:00 PM', isCompleted: true),
    WaterIntake(amount: 250, time: '03:30 PM', isCompleted: false),
    WaterIntake(amount: 250, time: '06:00 PM', isCompleted: false),
    WaterIntake(amount: 500, time: '08:30 PM', isCompleted: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Water Details', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.plus, color: Colors.blue, size: 18),
            onPressed: () {
              setState(() {
                _currentIntake += 250;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Stay Hydrated!', style: TextStyle(color: Colors.grey)),
            const Text('Your Daily Water\nIntake', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),

            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 180,
                  height: 180,
                  child: CircularProgressIndicator(
                    value: _currentIntake / _targetIntake,
                    strokeWidth: 12,
                    backgroundColor: Colors.blue.withAlpha(_alphaFromOpacity(0.1)),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(FontAwesomeIcons.droplet, color: Colors.blue),
                    Text('${(_currentIntake / 1000).toStringAsFixed(1)}L', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('of ${_targetIntake / 1000}L', style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ).animate().scale(),

            const SizedBox(height: 30),
            const Text('Today\'s Intake', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            ..._intakes.map((intake) => _buildIntakeRow(intake)),

            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WaterHistoryScreen()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.blue),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('View History', style: TextStyle(color: Colors.blue)),
              ),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildIntakeRow(WaterIntake intake) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: intake.isCompleted ? Colors.blue.withAlpha(_alphaFromOpacity(0.1)) : Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              FontAwesomeIcons.droplet,
              color: intake.isCompleted ? Colors.blue : Colors.grey,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${intake.amount}ml', style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(intake.time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          if (intake.isCompleted)
            const Icon(Icons.check_circle, color: Colors.green, size: 16),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: WORKOUT DETAILS SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailsScreen extends StatelessWidget {
  const WorkoutDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Workout Details', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=800'),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 20),
            const Text('Body Building', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('Full body workout • 35 min', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),

            Row(
              children: [
                _buildInfoBox('Calories', '120 kcal', Colors.orange),
                const SizedBox(width: 12),
                _buildInfoBox('Sets', '4 sets', Colors.green),
                const SizedBox(width: 12),
                _buildInfoBox('Reps', '12 reps', Colors.blue),
              ],
            ),

            const SizedBox(height: 24),
            const Text('Exercises', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _buildExerciseItem('Push-ups', '3 sets • 15 reps', true),
            _buildExerciseItem('Squats', '4 sets • 12 reps', false),
            _buildExerciseItem('Pull-ups', '3 sets • 8 reps', false),
            _buildExerciseItem('Lunges', '3 sets • 12 reps', false),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Start Workout', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBox(String label, String value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withAlpha(_alphaFromOpacity(0.1)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseItem(String name, String details, bool completed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: completed ? Colors.green.withAlpha(_alphaFromOpacity(0.05)) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: completed ? Colors.green : Colors.grey[200],
              shape: BoxShape.circle,
            ),
            child: Center(
              child: completed
                  ? const Icon(Icons.check, color: Colors.white, size: 20)
                  : const Icon(Icons.fitness_center, color: Colors.grey, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(details, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: FOOD DETAIL SCREEN
// ---------------------------------------------------------------------------

class FoodDetailScreen extends StatelessWidget {
  final FoodItem foodItem;

  const FoodDetailScreen({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(foodItem.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Image.network(
                foodItem.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (c, o, s) => Container(
                  color: Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
                  child: const Icon(FontAwesomeIcons.bowlFood, size: 50, color: Colors.orange),
                ),
              ),
            ).animate().fadeIn(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              foodItem.name,
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              foodItem.mealType,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          foodItem.calories,
                          style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text('Nutrition Facts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _buildNutritionRow('Protein', '15g'),
                  _buildNutritionRow('Carbs', '30g'),
                  _buildNutritionRow('Fat', '8g'),
                  _buildNutritionRow('Fiber', '5g'),

                  const SizedBox(height: 24),
                  const Text('Ingredients', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  const Text(
                    'Fresh ingredients prepared with care',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.orange),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Edit', style: TextStyle(color: Colors.orange)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Log Again'),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: ADD ACTIVITY SCREEN
// ---------------------------------------------------------------------------

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final List<String> activityTypes = ['Walking', 'Running', 'Cycling', 'Swimming', 'Yoga'];
  String selectedType = 'Walking';
  final TextEditingController durationController = TextEditingController();
  final TextEditingController distanceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Add Activity', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Activity Type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: activityTypes.map((type) => GestureDetector(
                onTap: () => setState(() => selectedType = type),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selectedType == type ? Colors.deepPurpleAccent : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    type,
                    style: TextStyle(
                      color: selectedType == type ? Colors.white : Colors.grey[700],
                      fontWeight: selectedType == type ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              )).toList(),
            ),

            const SizedBox(height: 24),
            const Text('Duration', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: durationController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter duration in minutes',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text('Distance (km)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: distanceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter distance',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Save Activity', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 9: ADD FOOD SCREEN
// ---------------------------------------------------------------------------

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final List<String> mealTypes = ['Breakfast', 'Lunch', 'Dinner', 'Snack'];
  String selectedMeal = 'Breakfast';
  final TextEditingController nameController = TextEditingController();
  final TextEditingController caloriesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Add Food', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Meal Type', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: mealTypes.map((type) => GestureDetector(
                onTap: () => setState(() => selectedMeal = type),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selectedMeal == type ? Colors.orange : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    type,
                    style: TextStyle(
                      color: selectedMeal == type ? Colors.white : Colors.grey[700],
                      fontWeight: selectedMeal == type ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              )).toList(),
            ),

            const SizedBox(height: 24),
            const Text('Food Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'Enter food name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text('Calories', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: caloriesController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter calories',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                suffixText: 'kcal',
              ),
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Add Food', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 10: ACTIVITY HISTORY SCREEN
// ---------------------------------------------------------------------------

class ActivityHistoryScreen extends StatelessWidget {
  const ActivityHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Activity History', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHistorySection('Today', [
            {'time': '6:00 AM', 'activity': 'Morning Walk', 'duration': '30 min', 'calories': '120'},
            {'time': '6:00 PM', 'activity': 'Evening Run', 'duration': '45 min', 'calories': '320'},
          ]),
          _buildHistorySection('Yesterday', [
            {'time': '7:00 AM', 'activity': 'Yoga', 'duration': '20 min', 'calories': '80'},
            {'time': '5:00 PM', 'activity': 'Cycling', 'duration': '60 min', 'calories': '280'},
          ]),
          _buildHistorySection('Mar 15', [
            {'time': '8:00 AM', 'activity': 'Swimming', 'duration': '40 min', 'calories': '300'},
          ]),
        ],
      ),
    );
  }

  Widget _buildHistorySection(String date, List<Map<String, String>> activities) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(date, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        ...activities.map((activity) => Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.deepPurpleAccent.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(activity['time']!.split(' ')[0], textAlign: TextAlign.center),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(activity['activity']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(activity['time']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(activity['duration']!),
                  Text('${activity['calories']} kcal', style: const TextStyle(color: Colors.orange, fontSize: 12)),
                ],
              ),
            ],
          ),
        )),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 11: STATISTICS SCREEN
// ---------------------------------------------------------------------------

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Statistics', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                          if (value.toInt() >= 0 && value.toInt() < days.length) {
                            return Text(days[value.toInt()]);
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[300]!)),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 5000),
                        FlSpot(1, 7500),
                        FlSpot(2, 6000),
                        FlSpot(3, 9000),
                        FlSpot(4, 8000),
                        FlSpot(5, 10000),
                        FlSpot(6, 7680),
                      ],
                      isCurved: true,
                      color: Colors.deepPurpleAccent,
                      barWidth: 3,
                      dotData: FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.deepPurpleAccent.withAlpha(_alphaFromOpacity(0.1)),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 24),
            _buildStatCard2('Total Steps', '48,245', 'This week'),
            _buildStatCard2('Total Calories', '3,450 kcal', 'This week'),
            _buildStatCard2('Avg. Daily Steps', '6,892', '+12%'),
            _buildStatCard2('Active Days', '5/7', '71%'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard2(String title, String value, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          Text(subtitle, style: const TextStyle(color: Colors.green)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 12: ACTIVITY CALENDAR SCREEN
// ---------------------------------------------------------------------------

class ActivityCalendarScreen extends StatelessWidget {
  const ActivityCalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Activity Calendar', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    'March 2025',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      childAspectRatio: 1,
                    ),
                    itemCount: 31,
                    itemBuilder: (context, index) {
                      int day = index + 1;
                      bool hasActivity = [6, 7, 8, 12, 13, 14, 15, 18, 19, 20, 21, 22].contains(day);
                      return Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: hasActivity ? Colors.deepPurpleAccent.withAlpha(_alphaFromOpacity(0.1)) : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '$day',
                            style: TextStyle(
                              fontWeight: hasActivity ? FontWeight.bold : FontWeight.normal,
                              color: hasActivity ? Colors.deepPurpleAccent : Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildLegend('Activity Day', Colors.deepPurpleAccent),
            _buildLegend('Rest Day', Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color.withAlpha(_alphaFromOpacity(0.2)),
              shape: BoxShape.circle,
              border: Border.all(color: color),
            ),
          ),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.poppins()),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 13: STEPS CHART SCREEN
// ---------------------------------------------------------------------------

class StepsChartScreen extends StatelessWidget {
  const StepsChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Steps Analytics', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 10000,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                          if (value.toInt() >= 0 && value.toInt() < days.length) {
                            return Text(days[value.toInt()]);
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 5000, color: Colors.deepPurpleAccent, width: 20)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 7500, color: Colors.deepPurpleAccent, width: 20)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 6000, color: Colors.deepPurpleAccent, width: 20)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 9000, color: Colors.deepPurpleAccent, width: 20)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 8000, color: Colors.deepPurpleAccent, width: 20)]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 10000, color: Colors.deepPurpleAccent, width: 20)]),
                    BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 7680, color: Colors.deepPurpleAccent, width: 20)]),
                  ],
                ),
              ),
            ).animate().fadeIn(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 14: SLEEP CHART SCREEN
// ---------------------------------------------------------------------------

class SleepChartScreen extends StatelessWidget {
  const SleepChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Sleep Analytics', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 300,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 10,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                          if (value.toInt() >= 0 && value.toInt() < days.length) {
                            return Text(days[value.toInt()]);
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                  ),
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  borderData: FlBorderData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 7.5, color: Colors.green, width: 20)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 6.0, color: Colors.green, width: 20)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 8.0, color: Colors.green, width: 20)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 5.5, color: Colors.green, width: 20)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 7.0, color: Colors.green, width: 20)]),
                    BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 8.5, color: Colors.green, width: 20)]),
                    BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 6.5, color: Colors.green, width: 20)]),
                  ],
                ),
              ),
            ).animate().fadeIn(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 15: WATER HISTORY SCREEN
// ---------------------------------------------------------------------------

class WaterHistoryScreen extends StatelessWidget {
  const WaterHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Water History', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildWaterDay('Today', 1500, 2000),
          _buildWaterDay('Yesterday', 1800, 2000),
          _buildWaterDay('Mar 15', 2000, 2000),
          _buildWaterDay('Mar 14', 1200, 2000),
          _buildWaterDay('Mar 13', 1600, 2000),
        ],
      ),
    );
  }

  Widget _buildWaterDay(String day, int amount, int target) {
    double percentage = amount / target;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(day, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${(amount / 1000).toStringAsFixed(1)}L / ${target / 1000}L'),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: percentage,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation(Colors.blue),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${(percentage * 100).toInt()}%',
                style: const TextStyle(color: Colors.blue, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}