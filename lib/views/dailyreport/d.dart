import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// CONSTANTS
// ---------------------------------------------------------------------------

const Color kLimeGreen = Color(0xFFD0FD3E);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Color(0xFF1E1E1E);
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum WorkoutFilter { day, week, month }
enum MetricType { calories, weight, bloodPressure, heartBeat }

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY REPORT SCREEN
// ---------------------------------------------------------------------------

class DailyReportScreen extends StatefulWidget {
  const DailyReportScreen({super.key});

  @override
  State<DailyReportScreen> createState() => DailyReportScreenState();
}

class DailyReportScreenState extends State<DailyReportScreen> {
  WorkoutFilter selectedFilter = WorkoutFilter.week;
  String selectedDate = "Today, 15 Jan";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: kCardWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 10,
                )
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: kTextBlack, size: 20),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms).scale(delay: 100.ms),
        title: Text(
          "Daily Report",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ).animate().fadeIn(duration: 500.ms),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const FaIcon(FontAwesomeIcons.calendarDay, color: kTextBlack, size: 20),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WorkoutDetailsScreen()),
                );
              },
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.2),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDateSelector(),
            const SizedBox(height: 1),
            _HealthGradeCard().animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              child: Text(
                "Health Metrics",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kTextBlack,
                ),
              ),
            ).animate().fadeIn(delay: 400.ms),
            _buildMetricsGrid(),
            const SizedBox(height: 1),
            _WorkoutChartCard(
              filter: selectedFilter,
              onFilterChanged: (val) => setState(() => selectedFilter = val),
            ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.1),
            const SizedBox(height: 4),
            _buildNavigationButtons(context),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    final List<Map<String, dynamic>> dates = [
      {"day": "11", "label": "11"},
      {"day": "12", "label": "12"},
      {"day": "13", "label": "13"},
      {"day": "14", "label": "14"},
      {"day": "Today, 15 Jan", "label": "Today"},
      {"day": "16", "label": "16"},
      {"day": "17", "label": "17"},
      {"day": "18", "label": "18"},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          bool isSelected = dates[index]["day"].toString().contains("Today");
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedDate = dates[index]["day"];
              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? kLimeGreen : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: !isSelected ? Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.2))) : null,
              ),
              alignment: Alignment.center,
              child: Text(
                dates[index]["label"],
                style: GoogleFonts.poppins(
                  color: isSelected ? kTextBlack : kTextGrey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ).animate().fadeIn(delay: (index * 50).ms).slideX(begin: 0.2),
          );
        },
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                title: "Calories",
                value: "620.98",
                unit: "Kcal",
                icon: FontAwesomeIcons.fireFlameCurved,
                delay: 500,
                color: Colors.orange,
              ),
            ),
            Expanded(
              child: _MetricCard(
                title: "Weight",
                value: "70.98",
                unit: "kg",
                icon: FontAwesomeIcons.weightScale,
                delay: 600,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: _MetricCard(
                title: "Blood Pressure",
                value: "120",
                unit: "mg/hg",
                icon: FontAwesomeIcons.droplet,
                delay: 700,
                chartType: "bar",
                color: Colors.red,
              ),
            ),
            Expanded(
              child: _MetricCard(
                title: "Heart beat",
                value: "80",
                unit: "bpm",
                icon: FontAwesomeIcons.heartPulse,
                delay: 800,
                chartType: "line",
                color: Colors.pink,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNavigationButtons(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WorkoutDetailsScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kLimeGreen,
                foregroundColor: kTextBlack,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "View Details",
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
                  MaterialPageRoute(builder: (context) => const ProgressStatsScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kTextBlack,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: kLimeGreen, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Progress Stats",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 900.ms, duration: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: WORKOUT DETAILS SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailsScreen extends StatefulWidget {
  const WorkoutDetailsScreen({super.key});

  @override
  State<WorkoutDetailsScreen> createState() => _WorkoutDetailsScreenState();
}

class _WorkoutDetailsScreenState extends State<WorkoutDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: kCardWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 10,
                )
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: kTextBlack, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: Text(
          "Workout Details",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ).animate().fadeIn(duration: 500.ms),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const FaIcon(FontAwesomeIcons.chartLine, color: kTextBlack, size: 20),
              onPressed: () {},
            ),
          ).animate().fadeIn(duration: 400.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 1),
            _buildTodayWorkoutCard(),
            const SizedBox(height: 1),
            _buildWorkoutCategories(),
            const SizedBox(height: 1),
            _buildRecentActivities(),
            const SizedBox(height: 16),
            _buildBackButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://randomuser.me/api/portraits/men/11.jpg',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Khondokar Lee",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kTextBlack,
                  ),
                ),
                Text(
                  "Today's Workout Plan",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: kTextGrey,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kLimeGreen.withAlpha(_alphaFromOpacity(0.2)),
              shape: BoxShape.circle,
            ),
            child: FaIcon(FontAwesomeIcons.dumbbell, color: kTextBlack, size: 20),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildTodayWorkoutCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kLimeGreen, kLimeGreen.withAlpha(_alphaFromOpacity(0.7))],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: kLimeGreen.withAlpha(_alphaFromOpacity(0.3)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Workout",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kTextBlack,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: kCardWhite,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "3 Exercises",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: kTextBlack,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          _buildExerciseItem("Running", "30 min", "300 kcal", Icons.directions_run),
          _buildExerciseItem("Push-ups", "3 sets × 15", "120 kcal", Icons.fitness_center),
          _buildExerciseItem("Stretching", "15 min", "80 kcal", Icons.self_improvement),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).scale();
  }

  Widget _buildExerciseItem(String name, String duration, String calories, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kCardWhite.withAlpha(_alphaFromOpacity(0.3)),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: kTextBlack, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: kTextBlack)),
                Text(duration, style: GoogleFonts.poppins(fontSize: 10, color: kTextBlack.withAlpha(_alphaFromOpacity(0.7)))),
              ],
            ),
          ),
          Text(calories, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)),
        ],
      ),
    );
  }

  Widget _buildWorkoutCategories() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Categories",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildCategoryItem("Cardio", FontAwesomeIcons.personRunning, Colors.orange),
              _buildCategoryItem("Strength", FontAwesomeIcons.dumbbell, Colors.purple),
              _buildCategoryItem("Yoga", FontAwesomeIcons.leaf, Colors.green),
              _buildCategoryItem("HIIT", FontAwesomeIcons.bolt, Colors.red),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1);
  }

  Widget _buildCategoryItem(String label, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withAlpha(_alphaFromOpacity(0.1)),
            shape: BoxShape.circle,
          ),
          child: FaIcon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
      ],
    );
  }

  Widget _buildRecentActivities() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recent Activities",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
              Text(
                "See All",
                style: GoogleFonts.poppins(fontSize: 12, color: kLimeGreen, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildActivityItem("Morning Run", "Today, 7:30 AM", "5.2 km"),
          _buildActivityItem("Upper Body", "Yesterday, 6:00 PM", "45 min"),
          _buildActivityItem("Yoga Session", "18 Jan, 8:00 AM", "30 min"),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildActivityItem(String title, String time, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: kLimeGreen.withAlpha(_alphaFromOpacity(0.2)),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: kTextBlack, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500, color: kTextBlack)),
                Text(time, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              ],
            ),
          ),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: kTextBlack)),
        ],
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Center(
      child: TextButton.icon(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back, color: kLimeGreen),
        label: Text(
          "Back to Report",
          style: GoogleFonts.poppins(color: kLimeGreen, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 500.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: PROGRESS STATS SCREEN
// ---------------------------------------------------------------------------

class ProgressStatsScreen extends StatefulWidget {
  const ProgressStatsScreen({super.key});

  @override
  State<ProgressStatsScreen> createState() => _ProgressStatsScreenState();
}

class _ProgressStatsScreenState extends State<ProgressStatsScreen> {
  int _selectedTab = 1; // Weekly selected by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: kCardWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 10,
                )
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: kTextBlack, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: Text(
          "Progress Stats",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ).animate().fadeIn(duration: 500.ms),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const FaIcon(FontAwesomeIcons.share, color: kTextBlack, size: 20),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Stats shared!")),
                );
              },
            ),
          ).animate().fadeIn(duration: 400.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatsSummary(),
            const SizedBox(height: 20),
            _buildTabSelector(),
            const SizedBox(height: 20),
            _buildProgressChart(),
            const SizedBox(height: 24),
            _buildAchievements(),
            const SizedBox(height: 16),
            _buildHomeButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsSummary() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("Total Workouts", "48", "+12"),
          _buildStatItem("Total Time", "128h", "+8h"),
          _buildStatItem("Calories", "24.5k", "+2.1k"),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).scale();
  }

  Widget _buildStatItem(String label, String value, String change) {
    bool isPositive = !change.contains('-');
    return Column(
      children: [
        Text(value, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: kTextBlack)),
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: isPositive ? Colors.green.withAlpha(_alphaFromOpacity(0.1)) : Colors.red.withAlpha(_alphaFromOpacity(0.1)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            change,
            style: GoogleFonts.poppins(
              fontSize: 8,
              color: isPositive ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _buildTab("Daily", 0),
          _buildTab("Weekly", 1),
          _buildTab("Monthly", 2),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    bool isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? kLimeGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: isSelected ? kTextBlack : kTextGrey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressChart() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Performance Overview",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: kTextBlack),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  horizontalInterval: 20,
                  drawVerticalLine: false,
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return Text(
                            days[value.toInt()],
                            style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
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
                        return Text(
                          '${value.toInt()}',
                          style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                        );
                      },
                      interval: 20,
                    ),
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: 6,
                minY: 0,
                maxY: 100,
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 45),
                      FlSpot(1, 52),
                      FlSpot(2, 68),
                      FlSpot(3, 72),
                      FlSpot(4, 65),
                      FlSpot(5, 78),
                      FlSpot(6, 85),
                    ],
                    isCurved: true,
                    color: kLimeGreen,
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                        radius: 4,
                        color: kCardWhite,
                        strokeWidth: 2,
                        strokeColor: kLimeGreen,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          kLimeGreen.withAlpha(_alphaFromOpacity(0.3)),
                          kLimeGreen.withAlpha(_alphaFromOpacity(0.0)),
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
    ).animate().fadeIn(delay: 200.ms).scale();
  }

  Widget _buildAchievements() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Achievements",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: kTextBlack),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildAchievementItem("🔥", "7 Day Streak", "Achieved"),
              _buildAchievementItem("💪", "100 Workouts", "75%"),
              _buildAchievementItem("🏃", "5K Run", "Completed"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1);
  }

  Widget _buildAchievementItem(String emoji, String title, String status) {
    bool isCompleted = status == "Achieved" || status == "Completed";
    bool isProgress = status.contains("%");

    Color statusColor = isCompleted ? Colors.green : (isProgress ? Colors.orange : kTextGrey);

    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: statusColor.withAlpha(_alphaFromOpacity(0.1)),
            shape: BoxShape.circle,
          ),
          child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
        ),
        const SizedBox(height: 8),
        Text(title, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w500, color: kTextBlack)),
        Container(
          margin: const EdgeInsets.only(top: 4),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: statusColor.withAlpha(_alphaFromOpacity(0.1)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            status,
            style: GoogleFonts.poppins(
              fontSize: 8,
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHomeButton(BuildContext context) {
    return Center(
      child: TextButton.icon(
        onPressed: () {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
        icon: const Icon(Icons.home, color: kLimeGreen),
        label: Text(
          "Back to Home",
          style: GoogleFonts.poppins(color: kLimeGreen, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// HEALTH GRADE CARD COMPONENT
// ---------------------------------------------------------------------------

class _HealthGradeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Health Grade",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: kTextBlack,
                    ),
                  ).animate().fadeIn(delay: 400.ms),
                  const SizedBox(height: 8),
                  Text(
                    "Perfect progress dude, keep going to apply your fitness activity",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: kTextGrey,
                    ),
                  ).animate().fadeIn(delay: 500.ms),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 100,
            height: 100,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 35,
                    startDegreeOffset: 270,
                    sections: [
                      PieChartSectionData(
                        color: kLimeGreen,
                        value: 80,
                        radius: 8,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                        value: 20,
                        radius: 8,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
                Text(
                  "80",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kTextBlack,
                  ),
                ).animate().scale(delay: 600.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// METRIC CARD COMPONENT
// ---------------------------------------------------------------------------

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final int delay;
  final String? chartType;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.delay,
    this.chartType,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(14),
      height: 160,
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.04)),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
              ),
              FaIcon(icon, color: color, size: 18),
            ],
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: kTextBlack),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        unit,
                        style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                      ),
                    ),
                  ],
                ),
              ),
              if (chartType != null)
                SizedBox(
                  width: 60,
                  height: 40,
                  child: chartType == "bar" ? _miniBarChart() : _miniLineChart(),
                ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }

  Widget _miniBarChart() {
    return BarChart(
      BarChartData(
        barGroups: List.generate(5, (index) => BarChartGroupData(
          x: index,
          barRods: [
            BarChartRodData(
              toY: (index + 2) * 2.0,
              color: kLimeGreen,
              width: 4,
              borderRadius: BorderRadius.circular(2),
            )
          ],
        )),
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
      ),
    );
  }

  Widget _miniLineChart() {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [FlSpot(0, 1), FlSpot(1, 3), FlSpot(2, 2), FlSpot(3, 4), FlSpot(4, 3)],
            isCurved: true,
            color: kLimeGreen,
            barWidth: 2,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: kLimeGreen.withAlpha(_alphaFromOpacity(0.1)),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// WORKOUT CHART CARD COMPONENT
// ---------------------------------------------------------------------------

class _WorkoutChartCard extends StatelessWidget {
  final WorkoutFilter filter;
  final Function(WorkoutFilter) onFilterChanged;

  const _WorkoutChartCard({required this.filter, required this.onFilterChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Workout",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: WorkoutFilter.values.map((f) {
                    bool active = filter == f;
                    return GestureDetector(
                      onTap: () => onFilterChanged(f),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: active ? kLimeGreen : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          f.name[0].toUpperCase() + f.name.substring(1),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: active ? FontWeight.bold : FontWeight.normal,
                            color: active ? kTextBlack : kTextGrey,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    getTooltipItems: (spots) => spots.map((s) => LineTooltipItem(
                      "Workout Progress",
                      TextStyle(color: kTextBlack),
                    )).toList(),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (val) => FlLine(
                    color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                    strokeWidth: 1,
                    dashArray: [5, 5],
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (val, meta) {
                        const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                        if (val.toInt() < days.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              days[val.toInt()],
                              style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 1),
                      FlSpot(1, 2),
                      FlSpot(2, 4),
                      FlSpot(3, 2),
                      FlSpot(4, 5),
                      FlSpot(5, 1),
                      FlSpot(6, 1.5),
                    ],
                    isCurved: true,
                    color: kLimeGreen,
                    barWidth: 4,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                        radius: spot.x == 2 ? 6 : 0,
                        color: kTextBlack,
                        strokeWidth: 2,
                        strokeColor: kLimeGreen,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          kLimeGreen.withAlpha(_alphaFromOpacity(0.3)),
                          kLimeGreen.withAlpha(0),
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
    );
  }
}