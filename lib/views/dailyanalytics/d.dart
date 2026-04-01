import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS
// ---------------------------------------------------------------------------

enum MealType { breakfast, lunch, dinner, snack }

class MealPlan {
  final String title;
  final String calories;
  final String time;
  final MealType type;

  MealPlan({
    required this.title,
    required this.calories,
    required this.time,
    required this.type,
  });
}

class ActivityLog {
  final String activity;
  final String duration;
  final String date;
  final IconData icon;

  ActivityLog({
    required this.activity,
    required this.duration,
    required this.date,
    required this.icon,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY ANALYTICS
// ---------------------------------------------------------------------------

class DailyAnalyticsScreen extends StatelessWidget {
  const DailyAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true, // Functional back button
        elevation: 0,
        leading: BackButton(),
        title: Text(
          "Analytics",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const FaIcon(FontAwesomeIcons.magnifyingGlass, size: 18, color: Colors.black),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 14),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Walking Card
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AnalyticsReportScreen())),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCEAF9), // Pastel Blue
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.directions_walk, color: Colors.black),
                        ),
                        const SizedBox(height: 12),
                        Text("Walking", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 20),
                        Text("89%", style: GoogleFonts.poppins(fontSize: 40, fontWeight: FontWeight.bold)),
                        Text("Goal achievement", style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                    _buildCircularIndicator("54 miles", 0.89),
                  ],
                ),
              ),
            ).animate().slideY(begin: 0.1),

            // Motivational Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFFD0FD3E),
                    child: FaIcon(FontAwesomeIcons.crown, size: 16, color: Colors.black),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Bravo! You Crushed It!", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text("You walked 5% more than last month.", style: GoogleFonts.poppins(fontSize: 11, color: Colors.black54)),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),

            // Calories & Time Grid
            Row(
              children: [
                Expanded(child: _buildGridStat("2559 kcal", "Calories burned", FontAwesomeIcons.fire, const Color(0xFFF7EDC0))),
                Expanded(child: _buildGridStat("52 mins", "Active today", FontAwesomeIcons.clock, const Color(0xFFF5D6C1))),
              ],
            ).animate().slideX(begin: 0.1, delay: 300.ms),

            // Steps Summary Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("10,120", style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold)),
                      Text("Steps walked today", style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                  const FaIcon(FontAwesomeIcons.shoePrints, color: Color(0xFF5A81FA), size: 30),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildCircularIndicator(String label, double value) {
    return SizedBox(
      height: 120,
      width: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 120, height: 120,
            child: CircularProgressIndicator(value: 1.0, strokeWidth: 10, color: Colors.white.withValues(alpha: 0.5)),
          ),
          SizedBox(
            width: 120, height: 120,
            child: CircularProgressIndicator(value: value, strokeWidth: 10, color: const Color(0xFF5A81FA), strokeCap: StrokeCap.round),
          ),
          Text(label, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildGridStat(String val, String label, IconData icon, Color bg) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(20),
      height: 150,
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(alignment: Alignment.topRight, child: FaIcon(icon, size: 18, color: Colors.black)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(val, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(label, style: GoogleFonts.poppins(fontSize: 11, color: Colors.black54)),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: ANALYTICS & REPORT (Enhanced)
// ---------------------------------------------------------------------------

class AnalyticsReportScreen extends StatelessWidget {
  const AnalyticsReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Report", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context)=> const DietPlanScreen())),
              icon: const FaIcon(FontAwesomeIcons.utensils, size: 18, color: Colors.black))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Workout Overview Bar Chart
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Workout Intensity", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                      const FaIcon(FontAwesomeIcons.chartBar, size: 16, color: Colors.grey),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (val, meta) => Text(['S','M','T','W','T','F','S'][val.toInt()], style: const TextStyle(fontSize: 10)),
                            ),
                          ),
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        barGroups: List.generate(7, (i) => BarChartGroupData(
                          x: i,
                          barRods: [BarChartRodData(toY: (i + 3) * 2.0, color: i == 4 ? const Color(0xFFD0FD3E) : Colors.black, width: 18, borderRadius: BorderRadius.circular(4))],
                        )),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2),

            // Stats Row
            Row(
              children: [
                Expanded(child: _buildSmallStat("Protein", "120g", const Color(0xFFD0FD3E))),
                Expanded(child: _buildSmallStat("Carbs", "200g", Colors.orangeAccent)),
              ],
            ).animate().fadeIn(delay: 300.ms),

            // Performance Trend
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Monthly Progress", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            isCurved: true,
                            color: const Color(0xFF5A81FA),
                            barWidth: 4,
                            spots: [
                              const FlSpot(0, 1), const FlSpot(1, 3), const FlSpot(2, 2),
                              const FlSpot(3, 5), const FlSpot(4, 3.5), const FlSpot(5, 4),
                            ],
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(show: true, color: const Color(0xFF5A81FA).withValues(alpha: 0.1)),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ).animate().scale(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallStat(String title, String val, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(val, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: 0.6, color: color, backgroundColor: color.withValues(alpha: 0.1)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: DIET & NUTRITIONAL PLAN
// ---------------------------------------------------------------------------

class DietPlanScreen extends StatelessWidget {
  const DietPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MealPlan> meals = [
      MealPlan(title: "Oatmeal with Berries", calories: "350 kcal", time: "08:30 AM", type: MealType.breakfast),
      MealPlan(title: "Grilled Chicken Salad", calories: "450 kcal", time: "01:00 PM", type: MealType.lunch),
      MealPlan(title: "Protein Shake", calories: "150 kcal", time: "04:30 PM", type: MealType.snack),
      MealPlan(title: "Salmon & Quinoa", calories: "500 kcal", time: "07:30 PM", type: MealType.dinner),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Diet Plan", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ActivityHistoryScreen())),
              icon: const FaIcon(FontAwesomeIcons.clockRotateLeft, size: 18, color: Colors.black))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Macro Breakdown Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  SizedBox(
                    width: 100, height: 100,
                    child: PieChart(
                      PieChartData(
                        sections: [
                          PieChartSectionData(color: const Color(0xFFD0FD3E), value: 40, showTitle: false, radius: 10),
                          PieChartSectionData(color: Colors.white, value: 30, showTitle: false, radius: 10),
                          PieChartSectionData(color: Colors.grey, value: 30, showTitle: false, radius: 10),
                        ],
                        centerSpaceRadius: 30,
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Daily Intake", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                      Text("1,800 / 2,200 kcal", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 10),
                      _macroIndicator("Protein", const Color(0xFFD0FD3E)),
                      _macroIndicator("Carbs", Colors.white),
                    ],
                  )
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Text("Today's Meals", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            ),

            // Meal List
            ...meals.map((meal) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(color: const Color(0xFFF4F6FA), borderRadius: BorderRadius.circular(15)),
                    child: Icon(_getMealIcon(meal.type), color: Colors.black),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(meal.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(meal.time, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Text(meal.calories, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFF5A81FA))),
                ],
              ),
            ).animate().slideX(begin: 0.1)),
          ],
        ),
      ),
    );
  }

  Widget _macroIndicator(String label, Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: GoogleFonts.poppins(color: Colors.white, fontSize: 11)),
      ],
    );
  }

  IconData _getMealIcon(MealType type) {
    switch (type) {
      case MealType.breakfast: return Icons.egg_alt;
      case MealType.lunch: return Icons.lunch_dining;
      case MealType.snack: return Icons.cookie;
      case MealType.dinner: return Icons.dinner_dining;
    }
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: ACTIVITY HISTORY
// ---------------------------------------------------------------------------

class ActivityHistoryScreen extends StatelessWidget {
  const ActivityHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ActivityLog> history = [
      ActivityLog(activity: "Morning Run", duration: "45 mins", date: "Today", icon: FontAwesomeIcons.personRunning),
      ActivityLog(activity: "Leg Day", duration: "60 mins", date: "Yesterday", icon: FontAwesomeIcons.dumbbell),
      ActivityLog(activity: "Swimming", duration: "30 mins", date: "22 Feb", icon: FontAwesomeIcons.personSwimming),
      ActivityLog(activity: "Yoga Session", duration: "40 mins", date: "21 Feb", icon: FontAwesomeIcons.personPraying),
      ActivityLog(activity: "Cycling", duration: "25 mins", date: "20 Feb", icon: FontAwesomeIcons.bicycle),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Activity History", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: history.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFD0FD3E).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: const Color(0xFFD0FD3E)),
              ),
              child: Column(
                children: [
                  Text("Total Active Time", style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
                  Text("18.5 Hours", style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold)),
                  Text("This Week", style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ).animate().scale();
          }

          final log = history[index - 1];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: const Color(0xFFF4F6FA), borderRadius: BorderRadius.circular(15)),
                  child: FaIcon(log.icon, size: 18, color: Colors.black),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(log.activity, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      Text(log.duration, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                Text(log.date, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
              ],
            ),
          ).animate().fadeIn(delay: Duration(milliseconds: 100 * index));
        },
      ),
    );
  }
}