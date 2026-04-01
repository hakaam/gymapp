import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// CONSTANTS & THEME
// ---------------------------------------------------------------------------

const Color kPrimaryBlue = Color(0xFF007AFF); // Bright Blue
const Color kCardColor = Colors.white;
const Color kTextBlack = Color(0xFF1E1E1E);
const Color kTextGrey = Color(0xFFA0A4A8);

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum WorkoutStatus { pending, completed, inProgress }
enum ActivityType { walking, running, cycling, swimming }
enum Period { daily, weekly, monthly }

// ---------------------------------------------------------------------------
// SCREEN 1: ANALYSIS SCREEN
// ---------------------------------------------------------------------------

class AnalysisScreenjshwsss extends StatefulWidget {
  const AnalysisScreenjshwsss({super.key});

  @override
  State<AnalysisScreenjshwsss> createState() => _AnalysisScreenjshwsssState();
}

class _AnalysisScreenjshwsssState extends State<AnalysisScreenjshwsss> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Analysis",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: kTextBlack),
            onPressed: () {},
          ).animate().shake(),
          IconButton(
            icon: const Icon(Icons.person_outline, color: kTextBlack),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WeeklyStreakScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [

            _buildWorkoutDistributionCard(),
            const SizedBox(height: 5),
            _buildRecentActivitiesCard(),
            const SizedBox(height: 5),
            _buildRecoveryCard(),
            const SizedBox(height: 5),
            _buildAiRecoveryCard(),
            const SizedBox(height: 5),
            _buildRestCard(),
            const SizedBox(height: 5),
            _buildNavigationButtons(),

          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ActivityStatusScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              "Activity Status",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WeeklyStreakScreen()),
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: kPrimaryBlue,
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: kPrimaryBlue),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              "Weekly Streak",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    ).animate().fadeIn(delay: 500.ms, duration: 400.ms);
  }

  Widget _buildRecoveryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Recovery Analysis",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 16)),
              const Icon(Icons.arrow_outward, size: 18, color: kTextGrey),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "8.74%",
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: kTextBlack,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Abs", style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
              Text("Recovered", style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  height: 12,
                  decoration: BoxDecoration(
                    color: kPrimaryBlue,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              ...List.generate(12, (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                child: Container(
                  width: 6,
                  height: 12,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E5EC),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              )),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1);
  }

  Widget _buildAiRecoveryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("AI Recovery",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: kPrimaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "AI Powered",
                  style: GoogleFonts.poppins(fontSize: 10, color: kPrimaryBlue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "95.05%",
            style: GoogleFonts.poppins(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: kTextBlack,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                barTouchData: BarTouchData(enabled: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                barGroups: List.generate(7, (index) {
                  double yValue = index == 3 ? 10 : (index % 3 + 2).toDouble();
                  Color barColor = index == 3 ? kPrimaryBlue : const Color(0xFFE0E5EC);
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: yValue,
                        color: barColor,
                        width: 16,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Mon", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              Text("Tue", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              Text("Wed", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              Text("Thu", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              Text("Fri", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              Text("Sat", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              Text("Sun", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms, duration: 400.ms);
  }

  Widget _buildRestCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Muscle Recovery",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 16)),
              const Icon(Icons.arrow_outward, size: 18, color: kTextGrey),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildRestIndicator("Abs", "45%", 5, 10),
              _buildRestIndicator("Chest", "94%", 9, 10),
              _buildRestIndicator("Shoulders", "22%", 2, 10),
              _buildRestIndicator("Legs", "68%", 7, 10),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 400.ms);
  }

  Widget _buildWorkoutDistributionCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Workout Distribution",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 16)),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: [
                  PieChartSectionData(
                    color: kPrimaryBlue,
                    value: 35,
                    title: '35%',
                    radius: 20,
                    titleStyle: GoogleFonts.poppins(fontSize: 10, color: Colors.white),
                  ),
                  PieChartSectionData(
                    color: Colors.orange,
                    value: 25,
                    title: '25%',
                    radius: 20,
                    titleStyle: GoogleFonts.poppins(fontSize: 10, color: Colors.white),
                  ),
                  PieChartSectionData(
                    color: Colors.green,
                    value: 20,
                    title: '20%',
                    radius: 20,
                    titleStyle: GoogleFonts.poppins(fontSize: 10, color: Colors.white),
                  ),
                  PieChartSectionData(
                    color: Colors.purple,
                    value: 20,
                    title: '20%',
                    radius: 20,
                    titleStyle: GoogleFonts.poppins(fontSize: 10, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildLegendItem("Cardio", kPrimaryBlue),
              _buildLegendItem("Strength", Colors.orange),
              _buildLegendItem("Yoga", Colors.green),
              _buildLegendItem("HIIT", Colors.purple),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms, duration: 400.ms);
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
      ],
    );
  }

  Widget _buildRecentActivitiesCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Recent Activities",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 16)),
              Text("See All", style: GoogleFonts.poppins(fontSize: 12, color: kPrimaryBlue)),
            ],
          ),
          const SizedBox(height: 12),
          _buildActivityItem("Morning Run", "5.2 km • 320 cal", "35 min", Icons.directions_run, Colors.orange),
          _buildActivityItem("Upper Body", "3 sets • 150 cal", "45 min", Icons.fitness_center, kPrimaryBlue),
          _buildActivityItem("Yoga Flow", "Full body stretch", "20 min", Icons.self_improvement, Colors.green),
          _buildActivityItem("Evening Walk", "2.5 km • 120 cal", "25 min", FontAwesomeIcons.personWalking, Colors.teal),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms, duration: 400.ms);
  }

  Widget _buildActivityItem(String title, String subtitle, String time, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              ],
            ),
          ),
          Text(time, style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
        ],
      ),
    );
  }

  Widget _buildRestIndicator(String label, String pct, int filledBars, int totalBars) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(totalBars, (index) {
            return Container(
              width: 4,
              height: 20,
              margin: const EdgeInsets.only(right: 2),
              decoration: BoxDecoration(
                color: index < filledBars ? kPrimaryBlue : const Color(0xFFE0E5EC),
                borderRadius: BorderRadius.circular(2),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey)),
        Text(pct, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: ACTIVITY STATUS SCREEN
// ---------------------------------------------------------------------------

class ActivityStatusScreen extends StatefulWidget {
  const ActivityStatusScreen({super.key});

  @override
  State<ActivityStatusScreen> createState() => _ActivityStatusScreenState();
}

class _ActivityStatusScreenState extends State<ActivityStatusScreen> {
  Period _selectedPeriod = Period.weekly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Activity Status",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: kTextBlack),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildGaugeCard("Walk", "8,432", "Steps", 0.75, kPrimaryBlue, FontAwesomeIcons.personWalking)),
                const SizedBox(width: 14),
                Expanded(child: _buildGaugeCard("Sleep", "7.5", "Hours", 0.65, Colors.indigo, Icons.nightlight_round)),
              ],
            ),
            const SizedBox(height: 11),
            Row(
              children: [
                Expanded(child: _buildGaugeCard("Water", "6", "Glasses", 0.6, Colors.blue, Icons.water_drop)),
                const SizedBox(width: 14),
                Expanded(child: _buildGaugeCard("Calories", "2,150", "kcal", 0.8, Colors.orange, Icons.local_fire_department)),
              ],
            ),
            const SizedBox(height: 4),
            _buildPeriodSelector(),
            const SizedBox(height: 3),
            _buildWorkingProgressChart(),
            const SizedBox(height: 2),
            _buildTodayActivitiesCard(),
            const SizedBox(height: 14),
            _buildUpcomingWorkoutsCard(),
            const SizedBox(height: 14),
            _buildNutritionSummaryCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _buildPeriodTab("Daily", Period.daily),
          _buildPeriodTab("Weekly", Period.weekly),
          _buildPeriodTab("Monthly", Period.monthly),
        ],
      ),
    );
  }

  Widget _buildPeriodTab(String label, Period period) {
    bool isSelected = _selectedPeriod == period;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedPeriod = period),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? kPrimaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isSelected ? Colors.white : kTextGrey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGaugeCard(String title, String value, String unit, double percent, Color color, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              Icon(icon, size: 16, color: kTextGrey),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20)),
          Text(unit, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: percent,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    ).animate().scale(duration: 400.ms);
  }

  Widget _buildWorkingProgressChart() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Working Progress", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) =>
                          Text(value.toInt().toString(), style: GoogleFonts.poppins(color: kTextGrey, fontSize: 10)),
                      interval: 25,
                      reservedSize: 25,
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const labels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        if (value.toInt() >= 0 && value.toInt() < labels.length) {
                          return Text(labels[value.toInt()],
                              style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey));
                        }
                        return const Text('');
                      },
                      interval: 1,
                    ),
                  ),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: 120,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 50),
                      FlSpot(1, 65),
                      FlSpot(2, 80),
                      FlSpot(3, 95),
                      FlSpot(4, 70),
                      FlSpot(5, 85),
                      FlSpot(6, 100),
                    ],
                    isCurved: true,
                    color: kPrimaryBlue,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                        radius: 4,
                        color: Colors.white,
                        strokeWidth: 2,
                        strokeColor: kPrimaryBlue,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          kPrimaryBlue.withValues(alpha: 0.3),
                          kPrimaryBlue.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms);
  }

  Widget _buildTodayActivitiesCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Today's Activities", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: kPrimaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text("5 tasks", style: GoogleFonts.poppins(fontSize: 10, color: kPrimaryBlue)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildChecklistItem("Morning Run", "7:00 AM", true),
          _buildChecklistItem("Breakfast", "8:30 AM", true),
          _buildChecklistItem("Workout - Upper Body", "5:00 PM", false),
          _buildChecklistItem("Evening Walk", "7:00 PM", false),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms, duration: 400.ms);
  }

  Widget _buildChecklistItem(String title, String time, bool isCompleted) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCompleted ? kPrimaryBlue : Colors.transparent,
              border: Border.all(color: isCompleted ? Colors.transparent : kTextGrey),
            ),
            child: isCompleted ? const Icon(Icons.check, color: Colors.white, size: 14) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title,
                style: GoogleFonts.poppins(
                  decoration: isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                  color: isCompleted ? kTextGrey : kTextBlack,
                )),
          ),
          Text(time, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
        ],
      ),
    );
  }

  Widget _buildUpcomingWorkoutsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Upcoming Workouts", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          _buildWorkoutItem(
            "Full Body Strength",
            "Today • 6:00 PM",
            "45 min",
            Icons.fitness_center,
          ),
          _buildWorkoutItem(
            "HIIT Cardio",
            "Tomorrow • 7:30 AM",
            "30 min",
            Icons.directions_run,
          ),
          _buildWorkoutItem(
            "Yoga Flow",
            "Wed • 8:00 AM",
            "60 min",
            Icons.self_improvement,
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 400.ms);
  }

  Widget _buildWorkoutItem(String title, String subtitle, String duration, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kPrimaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: kPrimaryBlue, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(duration, style: GoogleFonts.poppins(fontSize: 10)),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionSummaryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Nutrition Summary", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildNutrientItem("Protein", "85g", 0.7, Colors.blue),
              ),
              Expanded(
                child: _buildNutrientItem("Carbs", "210g", 0.8, Colors.green),
              ),
              Expanded(
                child: _buildNutrientItem("Fats", "45g", 0.5, Colors.orange),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms, duration: 400.ms);
  }

  Widget _buildNutrientItem(String label, String value, double progress, Color color) {
    return Column(
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey.shade200,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 4,
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WEEKLY STREAK SCREEN
// ---------------------------------------------------------------------------

class WeeklyStreakScreen extends StatefulWidget {
  const WeeklyStreakScreen({super.key});

  @override
  State<WeeklyStreakScreen> createState() => _WeeklyStreakScreenState();
}

class _WeeklyStreakScreenState extends State<WeeklyStreakScreen> {
  int _selectedDay = 2; // Wednesday selected by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Weekly Streak",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: kTextBlack),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Weekly Streak",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: kTextBlack,
              ),
            ).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 20),
            _buildStreakStatsCard(),
            const SizedBox(height: 20),
            _buildDaysRow(),
            const SizedBox(height: 24),
            Expanded(
              child: _buildStreakChart(),
            ),
            const SizedBox(height: 16),
            _buildMonthNavigator(),
            const SizedBox(height: 20),
            _buildStreakMilestones(),
          ],
        ),
      ),
    );
  }

  Widget _buildStreakStatsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.local_fire_department, color: Colors.orange, size: 24),
                  const SizedBox(width: 8),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "12",
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: kTextBlack,
                          ),
                        ),
                        TextSpan(
                          text: " days",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: kTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text("Current streak", style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: kPrimaryBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Text(
                  "On Track",
                  style: GoogleFonts.poppins(color: kPrimaryBlue, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1, duration: 400.ms);
  }

  Widget _buildDaysRow() {
    List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    List<String> dates = ['12', '13', '14', '15', '16', '17', '18'];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(7, (index) {
          bool isSelected = _selectedDay == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedDay = index),
            child: Column(
              children: [
                Text(days[index],
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: isSelected ? kPrimaryBlue : kTextGrey,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    )),
                const SizedBox(height: 8),
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected ? kPrimaryBlue : Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    dates[index],
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : kTextBlack,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 4,
                    height: 4,
                    decoration: const BoxDecoration(color: kPrimaryBlue, shape: BoxShape.circle),
                  ),
              ],
            ),
          );
        }),
      ),
    ).animate().fadeIn(delay: 100.ms, duration: 400.ms);
  }

  Widget _buildStreakChart() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: true,
            getDrawingVerticalLine: (value) => FlLine(
              color: Colors.grey.withValues(alpha: 0.1),
              strokeWidth: 1,
            ),
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.grey.withValues(alpha: 0.1),
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const labels = ['12', '13', '14', '15', '16', '17', '18'];
                  if (value.toInt() >= 0 && value.toInt() < labels.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(labels[value.toInt()],
                          style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  if (value == 0) return const Text('');
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text('${value.toInt()}h',
                        style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
                  );
                },
                interval: 1,
              ),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: 5,
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 1.5),
                FlSpot(1, 2.0),
                FlSpot(2, 3.5),
                FlSpot(3, 4.2),
                FlSpot(4, 3.8),
                FlSpot(5, 2.5),
                FlSpot(6, 4.0),
              ],
              isCurved: true,
              color: kPrimaryBlue,
              barWidth: 3,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) =>
                    FlDotCirclePainter(
                      radius: index == _selectedDay ? 6 : 4,
                      color: Colors.white,
                      strokeWidth: 2,
                      strokeColor: kPrimaryBlue,
                    ),
              ),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    kPrimaryBlue.withValues(alpha: 0.3),
                    kPrimaryBlue.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthNavigator() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      height: 60,
      decoration: BoxDecoration(
        color: kPrimaryBlue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 50,
            height: 50,
            margin: const EdgeInsets.only(left: 5),
            decoration: const BoxDecoration(
              color: kPrimaryBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.chevron_left, color: Colors.white),
          ),
          Text(
            "March 2025",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              color: kTextBlack,
            ),
          ),
          Container(
            width: 50,
            height: 50,
            margin: const EdgeInsets.only(right: 5),
            decoration: const BoxDecoration(
              color: kPrimaryBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.chevron_right, color: Colors.white),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1, delay: 200.ms, duration: 400.ms);
  }

  Widget _buildStreakMilestones() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Milestones", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMilestoneItem("7 days", "Bronze", Icons.emoji_events, Colors.brown, 12),
              _buildMilestoneItem("14 days", "Silver", Icons.emoji_events, Colors.grey, 7),
              _buildMilestoneItem("30 days", "Gold", Icons.emoji_events, Colors.amber, 0),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms, duration: 400.ms);
  }

  Widget _buildMilestoneItem(String days, String medal, IconData icon, Color color, int progress) {
    bool isCompleted = progress >= int.parse(days.split(' ')[0]);
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isCompleted ? color.withValues(alpha: 0.2) : Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: isCompleted ? color : kTextGrey, size: 24),
            ),
            if (isCompleted)
              const Positioned(
                right: 0,
                bottom: 0,
                child: Icon(Icons.check_circle, color: Colors.green, size: 16),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(days, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
        Text(medal, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
      ],
    );
  }
}