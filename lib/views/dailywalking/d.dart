import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper function as requested for opacity
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enum with lowercase properties as requested
enum MenuCategory {
  walking,
  calories,
  workout,
  pushup
}

// Food item model
class FoodItem {
  final String name;
  final int calories;
  final String mealType;
  final String time;

  FoodItem({
    required this.name,
    required this.calories,
    required this.mealType,
    required this.time,
  });
}

// Workout model
class WorkoutItem {
  final String name;
  final String duration;
  final String intensity;
  final int calories;
  final bool isCompleted;

  WorkoutItem({
    required this.name,
    required this.duration,
    required this.intensity,
    required this.calories,
    this.isCompleted = false,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: TODAY'S MENU (WALKING EXPANDED)
// ---------------------------------------------------------------------------

class DailyWalking extends StatefulWidget {
  const DailyWalking({super.key});

  @override
  State<DailyWalking> createState() => DailyWalkingState();
}

class DailyWalkingState extends State<DailyWalking> {
  final int _steps = 7495;
  final int _stepGoal = 10000;
  final double _distance = 3.5;
  final int _caloriesBurned = 195;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            BackButton(),
            CircleAvatar(
              radius: 20,
              backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
            ).animate().scale(duration: 400.ms),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Hi, Jonathan 👋",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w400),
                ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
                Text(
                  "Today's Menu",
                  style: const TextStyle(fontSize: 20, color: Colors.black, fontWeight: FontWeight.bold),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationsScreen()),
              );
            },
            icon: const Icon(FontAwesomeIcons.bell, color: Colors.black, size: 20),
          ).animate().shake(delay: 1.seconds),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const SizedBox(height: 8),
              // Blue Expanded Card
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WalkingDetailScreen()),
                  );
                },
                child: _buildWalkingExpandedCard(),
              ),

              // Collapsed Calories Card
              _buildCollapsedCard(
                category: MenuCategory.calories,
                title: "Daily Calories",
                subtitle: "582 of 2250 calories",
                icon: FontAwesomeIcons.pizzaSlice,
                iconColor: Colors.orange,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CaloriesExpandedScreen())),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),

              _buildCollapsedCard(
                category: MenuCategory.workout,
                title: "30 minutes workout",
                subtitle: "Today's menu: Aerobic workout",
                icon: FontAwesomeIcons.stopwatch,
                iconColor: const Color(0xFF8B42FF),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutDetailScreen())),
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),

              _buildCollapsedCard(
                category: MenuCategory.pushup,
                title: "Morning Push Up",
                subtitle: "8 push up per set • 5 sets",
                icon: Icons.wb_sunny_rounded,
                iconColor: const Color(0xFF28C76F),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PushUpDetailScreen())),
              ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWalkingExpandedCard() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF217195),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF217195).withAlpha(_alphaFromOpacity(0.3)),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(FontAwesomeIcons.shoePrints, color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Daily Walking", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Text("Calories consumption in a day", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ],
              ),
              const Icon(Icons.keyboard_arrow_up, color: Colors.white),
            ],
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 180,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: 180,
                    sectionsSpace: 0,
                    centerSpaceRadius: 80,
                    sections: [
                      PieChartSectionData(
                        color: Colors.white,
                        value: (_steps / _stepGoal) * 100,
                        radius: 12,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        color: Colors.white.withAlpha(_alphaFromOpacity(0.3)),
                        value: 100 - ((_steps / _stepGoal) * 100),
                        radius: 12,
                        showTitle: false,
                      ),
                    ],
                  ),
                ).animate().rotate(begin: -0.5, end: 0, duration: 800.ms, curve: Curves.easeOutBack),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "$_steps",
                      style: const TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold),
                    ),
                    const Text("Steps", style: TextStyle(color: Colors.white70, fontSize: 16)),
                  ],
                ).animate().scale(delay: 400.ms),
              ],
            ),
          ),
          const Divider(color: Colors.white24, height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStat("Distance", _distance.toStringAsFixed(1), "km"),
              _buildStat("Calories", "$_caloriesBurned", "Kcal"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }

  Widget _buildStat(String label, String value, String unit) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(text: value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              TextSpan(text: " $unit", style: const TextStyle(color: Colors.white70, fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCollapsedCard({
    required MenuCategory category,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: iconColor.withAlpha(_alphaFromOpacity(0.1)), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          trailing: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: CALORIES EXPANDED SCREEN
// ---------------------------------------------------------------------------

class CaloriesExpandedScreen extends StatefulWidget {
  const CaloriesExpandedScreen({super.key});

  @override
  State<CaloriesExpandedScreen> createState() => _CaloriesExpandedScreenState();
}

class _CaloriesExpandedScreenState extends State<CaloriesExpandedScreen> {
  final int _caloriesConsumed = 582;
  final int _calorieGoal = 2250;

  final List<FoodItem> breakfastItems = [
    FoodItem(name: "Oatmeal with Berries", calories: 285, mealType: "Breakfast", time: "08:30 AM"),
    FoodItem(name: "Greek Yogurt", calories: 120, mealType: "Breakfast", time: "08:30 AM"),
  ];

  final List<FoodItem> lunchItems = [
    FoodItem(name: "Grilled Chicken Salad", calories: 350, mealType: "Lunch", time: "01:00 PM"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hi, Jonathan 👋", style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                const Text("Today's Menu", style: TextStyle(fontSize: 22, color: Colors.black, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.bell, color: Colors.black, size: 20),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationsScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const SizedBox(height: 8),
              // Collapsed Walking Card (navigates back)
              _buildCollapsedBackCard(
                context,
                title: "Daily Walking",
                subtitle: "$_steps of 10,000 steps",
                icon: FontAwesomeIcons.shoePrints,
                iconColor: const Color(0xFF217195),
              ).animate().fadeIn().slideY(begin: -0.2),

              // Orange Expanded Card
              _buildCaloriesExpandedCard(),

              // Food Log Section
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Meals",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AddFoodScreen()),
                      );
                    },
                    child: const Text("+ Add Food"),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              // Breakfast Section
              if (breakfastItems.isNotEmpty) ...[
                const SizedBox(height: 12),
                _buildMealSection("Breakfast", breakfastItems),
              ],

              // Lunch Section
              if (lunchItems.isNotEmpty) ...[
                const SizedBox(height: 12),
                _buildMealSection("Lunch", lunchItems),
              ],

              // Add more meals button
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!, style: BorderStyle.solid),
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey[50],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_circle_outline, color: Color(0xFFE8763E)),
                    SizedBox(width: 8),
                    Text("Log Another Meal", style: TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  final int _steps = 7495; // For demo

  Widget _buildCaloriesExpandedCard() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8763E),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE8763E).withAlpha(_alphaFromOpacity(0.3)),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withAlpha(_alphaFromOpacity(0.2)), shape: BoxShape.circle),
                    child: const Icon(FontAwesomeIcons.pizzaSlice, color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Daily Calories", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Text("Calories consumption in a day", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.keyboard_arrow_up, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "$_caloriesConsumed",
                style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12, left: 8),
                child: Text("of $_calorieGoal", style: const TextStyle(color: Colors.white70, fontSize: 24)),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: Text("Calories", style: TextStyle(color: Colors.white70, fontSize: 14)),
              ),
            ],
          ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1),
          const SizedBox(height: 12),
          // Custom Segmented Progress Bar
          Row(
            children: List.generate(10, (index) {
              double segmentValue = (_caloriesConsumed / _calorieGoal) * 10;
              return Expanded(
                child: Container(
                  height: 6,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: index < segmentValue.toInt()
                        ? Colors.white
                        : Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              );
            }),
          ).animate().shimmer(delay: 500.ms),
          const SizedBox(height: 30),
          const Text("Food suggestions", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 16),
          _buildSuggestionRow("One bowl of salad and salmon", "285 Kcal"),
          const SizedBox(height: 12),
          _buildSuggestionRow("Oven Baked Chicken breast", "482 Kcal"),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AddFoodScreen()),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Colors.white24),
                ),
              ),
              child: const Text(
                "+ Record Your Consumptions",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ).animate().scale(delay: 700.ms),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }

  Widget _buildSuggestionRow(String name, String cal) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: const TextStyle(color: Colors.white70, fontSize: 14)),
        Text(cal, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCollapsedBackCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color iconColor}) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
        ),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: iconColor.withAlpha(_alphaFromOpacity(0.1)), shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.keyboard_arrow_down),
        ),
      ),
    );
  }

  Widget _buildMealSection(String title, List<FoodItem> items) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.03)), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text(
                "${items.fold(0, (sum, item) => sum + item.calories)} kcal",
                style: const TextStyle(color: Color(0xFFE8763E), fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    item.name,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                Text(
                  "${item.calories} kcal",
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
          )),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WALKING DETAIL SCREEN
// ---------------------------------------------------------------------------

class WalkingDetailScreen extends StatefulWidget {
  const WalkingDetailScreen({super.key});

  @override
  State<WalkingDetailScreen> createState() => _WalkingDetailScreenState();
}

class _WalkingDetailScreenState extends State<WalkingDetailScreen> {
  final int _steps = 7495;
  final int _stepGoal = 10000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF217195),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Walking Tracker",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.share, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                height: 200,
                                width: 200,
                                child: CircularProgressIndicator(
                                  value: _steps / _stepGoal,
                                  strokeWidth: 12,
                                  backgroundColor: Colors.grey[200],
                                  valueColor: const AlwaysStoppedAnimation(Color(0xFF217195)),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "$_steps",
                                    style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "of $_stepGoal steps",
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ],
                          ).animate().scale(),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          "Today's Activity",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ).animate().fadeIn(delay: 200.ms),
                        const SizedBox(height: 16),
                        _buildActivityRow("08:30", "Morning Walk", "2,345 steps", "0.8 km"),
                        _buildActivityRow("12:15", "Lunch Walk", "1,890 steps", "0.6 km"),
                        _buildActivityRow("17:45", "Evening Walk", "3,260 steps", "1.1 km"),
                        const SizedBox(height: 30),
                        const Text(
                          "Weekly Progress",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ).animate().fadeIn(delay: 400.ms),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 150,
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 12000,
                              barTouchData: BarTouchData(enabled: false),
                              titlesData: FlTitlesData(
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                                      if (value.toInt() >= 0 && value.toInt() < days.length) {
                                        return Text(days[value.toInt()]);
                                      }
                                      return const Text('');
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              ),
                              gridData: FlGridData(show: false),
                              borderData: FlBorderData(show: false),
                              barGroups: [
                                BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8500, color: const Color(0xFF217195), width: 15)]),
                                BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 9200, color: const Color(0xFF217195), width: 15)]),
                                BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 7800, color: const Color(0xFF217195), width: 15)]),
                                BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 10500, color: const Color(0xFF217195), width: 15)]),
                                BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 8900, color: const Color(0xFF217195), width: 15)]),
                                BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 6200, color: const Color(0xFF217195), width: 15)]),
                                BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 7495, color: const Color(0xFF217195), width: 15)]),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: 500.ms),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityRow(String time, String name, String steps, String distance) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
              color: const Color(0xFF217195).withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(FontAwesomeIcons.shoePrints, color: Color(0xFF217195), size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(time, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(steps, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(distance, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WORKOUT DETAIL SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailScreen extends StatefulWidget {
  const WorkoutDetailScreen({super.key});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  final List<WorkoutItem> workouts = [
    WorkoutItem(name: "Jumping Jacks", duration: "5 min", intensity: "Medium", calories: 85, isCompleted: true),
    WorkoutItem(name: "Squats", duration: "8 min", intensity: "High", calories: 120, isCompleted: false),
    WorkoutItem(name: "Mountain Climbers", duration: "5 min", intensity: "High", calories: 95, isCompleted: false),
    WorkoutItem(name: "Lunges", duration: "6 min", intensity: "Medium", calories: 90, isCompleted: false),
    WorkoutItem(name: "Burpees", duration: "6 min", intensity: "High", calories: 110, isCompleted: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "30 Min Workout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.timer_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B42FF), Color(0xFF6A1B9A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      top: 20,
                      child: FaIcon(
                        FontAwesomeIcons.stopwatch,
                        size: 80,
                        color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Aerobic Workout",
                            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.timer, color: Colors.white70, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                "30 min • ${workouts.where((w) => w.isCompleted).length}/${workouts.length} completed",
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Exercises",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Start All"),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 8),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ExerciseDetailScreen(exercise: workouts[index]),
                        ),
                      );
                    },
                    child: _buildWorkoutItem(workouts[index], index),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWorkoutItem(WorkoutItem workout, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: workout.isCompleted ? const Color(0xFF8B42FF).withAlpha(_alphaFromOpacity(0.05)) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: workout.isCompleted ? const Color(0xFF8B42FF) : Colors.grey[200]!,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF8B42FF).withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: Text(
              "${index + 1}",
              style: const TextStyle(
                color: Color(0xFF8B42FF),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  workout.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Icon(Icons.timer, size: 12, color: Colors.grey[600]),
                    const SizedBox(width: 2),
                    Text(
                      workout.duration,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: workout.intensity == "High"
                            ? Colors.red.withAlpha(_alphaFromOpacity(0.1))
                            : Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        workout.intensity,
                        style: TextStyle(
                          fontSize: 10,
                          color: workout.intensity == "High" ? Colors.red : Colors.orange,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                "${workout.calories} kcal",
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF8B42FF)),
              ),
              if (workout.isCompleted)
                const Icon(Icons.check_circle, color: Colors.green, size: 16),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: (200 + index * 50).ms).slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: EXERCISE DETAIL SCREEN
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatelessWidget {
  final WorkoutItem exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: const Color(0xFF8B42FF).withAlpha(_alphaFromOpacity(0.1)),
              child: const Center(
                child: FaIcon(
                  FontAwesomeIcons.personRunning,
                  size: 100,
                  color: Color(0xFF8B42FF),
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
                      Text(
                        exercise.name,
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF8B42FF).withAlpha(_alphaFromOpacity(0.1)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          exercise.duration,
                          style: const TextStyle(color: Color(0xFF8B42FF), fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 16),

                  const Text(
                    "Instructions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ).animate().fadeIn(delay: 300.ms),

                  const SizedBox(height: 8),

                  _buildInstruction("1", "Stand with feet shoulder-width apart"),
                  _buildInstruction("2", "Keep your back straight and core engaged"),
                  _buildInstruction("3", "Perform the movement with controlled pace"),
                  _buildInstruction("4", "Breathe steadily throughout the exercise"),

                  const SizedBox(height: 24),

                  const Text(
                    "Common Mistakes",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 8),

                  _buildMistake("Rushing through the movement"),
                  _buildMistake("Holding breath"),
                  _buildMistake("Poor form"),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B42FF),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "Mark as Completed",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstruction(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF8B42FF),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 14)),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }

  Widget _buildMistake(String mistake) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 16),
          const SizedBox(width: 8),
          Text(mistake, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: PUSH UP DETAIL SCREEN
// ---------------------------------------------------------------------------

class PushUpDetailScreen extends StatefulWidget {
  const PushUpDetailScreen({super.key});

  @override
  State<PushUpDetailScreen> createState() => _PushUpDetailScreenState();
}

class _PushUpDetailScreenState extends State<PushUpDetailScreen> {
  int _completedSets = 2;
  final int _totalSets = 5;
  final int _repsPerSet = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Morning Push Up",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF28C76F), Color(0xFF1B5E20)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      top: 20,
                      child: Icon(
                        Icons.wb_sunny_rounded,
                        size: 80,
                        color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "$_completedSets/$_totalSets",
                            style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                          ),
                          const Text(
                            "Sets Completed",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatSmall("Reps/Set", "$_repsPerSet"),
                    _buildStatSmall("Total Reps", "${_totalSets * _repsPerSet}"),
                    _buildStatSmall("Rest", "45s"),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              const Text(
                "Sets",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 12),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _totalSets,
                itemBuilder: (context, index) {
                  bool isCompleted = index < _completedSets;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isCompleted ? const Color(0xFF28C76F).withAlpha(_alphaFromOpacity(0.05)) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isCompleted ? const Color(0xFF28C76F) : Colors.grey[200]!,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: isCompleted ? const Color(0xFF28C76F) : Colors.grey[200],
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: isCompleted
                                ? const Icon(Icons.check, color: Colors.white, size: 16)
                                : Text(
                              "${index + 1}",
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Set ${index + 1}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isCompleted ? const Color(0xFF28C76F) : Colors.black,
                            ),
                          ),
                        ),
                        Text(
                          "$_repsPerSet reps",
                          style: TextStyle(
                            color: isCompleted ? const Color(0xFF28C76F) : Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: (300 + index * 50).ms);
                },
              ),

              const SizedBox(height: 24),

              if (_completedSets < _totalSets)
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        if (_completedSets < _totalSets) {
                          _completedSets++;
                        }
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF28C76F),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      "Complete Set ${_completedSets + 1}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ).animate().fadeIn(delay: 600.ms),

              if (_completedSets >= _totalSets)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF28C76F).withAlpha(_alphaFromOpacity(0.1)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle, color: Color(0xFF28C76F)),
                      SizedBox(width: 8),
                      Text(
                        "Workout Complete!",
                        style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF28C76F)),
                      ),
                    ],
                  ),
                ).animate().scale(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatSmall(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: ADD FOOD SCREEN
// ---------------------------------------------------------------------------

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  String _selectedMeal = "Breakfast";
  final TextEditingController _foodController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();

  final List<String> meals = ["Breakfast", "Lunch", "Dinner", "Snack"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Add Food",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Select Meal",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ).animate().fadeIn(),

              const SizedBox(height: 12),

              Row(
                children: meals.map((meal) {
                  bool isSelected = _selectedMeal == meal;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedMeal = meal),
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFFE8763E) : Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          meal,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey[600],
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              const Text(
                "Food Name",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 8),

              TextField(
                controller: _foodController,
                decoration: InputDecoration(
                  hintText: "e.g., Grilled Chicken Salad",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 16),

              const Text(
                "Calories",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 8),

              TextField(
                controller: _caloriesController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "e.g., 350",
                  suffixText: "kcal",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ).animate().fadeIn(delay: 600.ms),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE8763E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Add Food",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
              ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: NOTIFICATIONS SCREEN
// ---------------------------------------------------------------------------

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Notifications",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationCard(
            "Morning Reminder",
            "Don't forget your morning push-ups!",
            "5 min ago",
            Icons.wb_sunny,
            const Color(0xFF28C76F),
          ),
          _buildNotificationCard(
            "Walking Goal",
            "You're 2,505 steps away from your daily goal",
            "2 hours ago",
            FontAwesomeIcons.shoePrints,
            const Color(0xFF217195),
          ),
          _buildNotificationCard(
            "Meal Time",
            "Time to log your lunch",
            "3 hours ago",
            FontAwesomeIcons.pizzaSlice,
            Colors.orange,
          ),
          _buildNotificationCard(
            "Workout Reminder",
            "Your 30 min workout is waiting",
            "5 hours ago",
            FontAwesomeIcons.stopwatch,
            const Color(0xFF8B42FF),
          ),
          _buildNotificationCard(
            "Weekly Summary",
            "You've completed 4 workouts this week",
            "Yesterday",
            Icons.insights,
            Colors.purple,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(String title, String message, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(message, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
              ],
            ),
          ),
          Text(time, style: TextStyle(color: Colors.grey[400], fontSize: 11)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}