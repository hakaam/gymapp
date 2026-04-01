import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enum with lowercase properties as requested
enum GoalStatus { complete, progress, incomplete }

// Goal model
class Goal {
  final String title;
  final String current;
  final String target;
  final String unit;
  final double progress;
  final GoalStatus status;
  final IconData icon;
  final Color color;

  Goal({
    required this.title,
    required this.current,
    required this.target,
    required this.unit,
    required this.progress,
    required this.status,
    required this.icon,
    required this.color,
  });
}

// Achievement model
class Achievement {
  final String title;
  final String description;
  final String date;
  final IconData icon;
  final Color color;

  Achievement({
    required this.title,
    required this.description,
    required this.date,
    required this.icon,
    required this.color,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: GOAL TRACKER SCREEN (MAIN)
// ---------------------------------------------------------------------------

class GoalTrackerScreen extends StatefulWidget {
  const GoalTrackerScreen({super.key});

  @override
  State<GoalTrackerScreen> createState() => _GoalTrackerScreenState();
}

class _GoalTrackerScreenState extends State<GoalTrackerScreen> {
  // Constant colors for the theme
   Color primaryTeal = Color(0xFF4DB6AC);
   Color primaryLime = Color(0xFFC6FF00);
   Color bgGrey = Color(0xFFF8F9FA);

  final List<Goal> goals = [
    Goal(
      title: "Protein",
      current: "95",
      target: "95",
      unit: "gram",
      progress: 1.0,
      status: GoalStatus.complete,
      icon: FontAwesomeIcons.bacon,
      color: const Color(0xFF4CAF50),
    ),
    Goal(
      title: "Step",
      current: "1453",
      target: "2100",
      unit: "steps",
      progress: 0.69,
      status: GoalStatus.progress,
      icon: FontAwesomeIcons.shoePrints,
      color: const Color(0xFFFFA000),
    ),
    Goal(
      title: "Karbo",
      current: "0",
      target: "240",
      unit: "gram",
      progress: 0.0,
      status: GoalStatus.incomplete,
      icon: FontAwesomeIcons.breadSlice,
      color: const Color(0xFFE53935),
    ),
    Goal(
      title: "Sleep",
      current: "2h 36m",
      target: "08h",
      unit: "hours",
      progress: 0.32,
      status: GoalStatus.progress,
      icon: FontAwesomeIcons.bed,
      color: const Color(0xFFFFA000),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),
        title: Text(
          "Goal Tracker",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ).animate().fadeIn(duration: 500.ms),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarScreen()),
              );
            },
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.2),
          IconButton(
            icon: const Icon(Icons.insights, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StatisticsScreen()),
              );
            },
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.2),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          children: [

            // 1. TOP PROGRESS BAR (47%)
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProgressDetailScreen()),
                );
              },
              child: _buildMainProgress(primaryTeal, primaryLime)
                  .animate()
                  .fadeIn(duration: 600.ms)
                  .slideY(begin: 0.1),
            ),

            const SizedBox(height: 8),

            // 2. STAT CARDS ROW
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WeeklyGoalsScreen()),
                      );
                    },
                    child: _buildWeeklyGoalCard(primaryTeal)
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideX(begin: -0.1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const IncompleteGoalsScreen()),
                      );
                    },
                    child: _buildIncompleteGoalCard(primaryLime)
                        .animate()
                        .fadeIn(delay: 300.ms)
                        .slideX(begin: 0.1),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 7),

            // 3. CALORIE LEFT SECTION
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NutritionDetailScreen()),
                );
              },
              child: _buildCalorieLeftCard()
                  .animate()
                  .fadeIn(delay: 400.ms)
                  .slideY(begin: 0.1),
            ),

            const SizedBox(height: 7),

            // 4. GOALS OVERVIEW LIST
            _buildGoalsOverviewSection()
                .animate()
                .fadeIn(delay: 500.ms)
                .slideY(begin: 0.2),

            const SizedBox(height: 24),

            // 5. ACHIEVEMENTS SECTION
            _buildAchievementsSection()
                .animate()
                .fadeIn(delay: 600.ms)
                .slideY(begin: 0.2),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildMainProgress(Color start, Color end) {
    return Column(
      children: [
        Container(
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.grey.withAlpha(_alphaFromOpacity(0.2)),
                        ],
                        stops: const [0.47, 0.47],
                      ),
                    ),
                  ),
                ),
              ),
              FractionallySizedBox(
                widthFactor: 0.47,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [start, end]),
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("0%", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text("47%", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
            Text("100%", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
          ],
        ),
      ],
    );
  }

  Widget _buildWeeklyGoalCard(Color teal) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
              children: const [
                TextSpan(text: "40%"),
                TextSpan(text: " complete", style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: Colors.grey)),
              ],
            ),
          ),
          Text("Weekly goals", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(8, (index) {
              return Container(
                width: 8,
                height: 35,
                decoration: BoxDecoration(
                  color: index < 4 ? teal : Colors.grey.withAlpha(_alphaFromOpacity(0.2)),
                  borderRadius: BorderRadius.circular(4),
                ),
              );
            }),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("0%", style: TextStyle(fontSize: 10, color: Colors.grey)),
              Text("100%", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildIncompleteGoalCard(Color lime) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),
              children: const [
                TextSpan(text: "20%"),
                TextSpan(text: " goals", style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: Colors.grey)),
              ],
            ),
          ),
          Text("Incomplete", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
          const SizedBox(height: 10),
          SizedBox(
            height: 60,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 1), FlSpot(1, 1.5), FlSpot(2, 1.2),
                      FlSpot(3, 3), FlSpot(4, 3.5), FlSpot(5, 5),
                    ],
                    isCurved: true,
                    color: lime,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      checkToShowDot: (spot, barData) => spot.x == 5,
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: lime.withAlpha(_alphaFromOpacity(0.2)),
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

  Widget _buildCalorieLeftCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(color: Colors.black, fontSize: 28, fontWeight: FontWeight.bold),
                  children: const [
                    TextSpan(text: "346 "),
                    TextSpan(text: "gram", style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal, color: Colors.grey)),
                  ],
                ),
              ),
              Text("Total calorie left", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
            ],
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  value: 0.6,
                  strokeWidth: 6,
                  color: Colors.orangeAccent,
                  backgroundColor: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                ),
              ),
              const FaIcon(FontAwesomeIcons.fire, color: Colors.orange, size: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGoalsOverviewSection() {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 15)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Goals Overview", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddGoalScreen()),
                  );
                },
                icon: const Icon(Icons.add_circle, color: Colors.black),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...goals.map((goal) => GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GoalDetailScreen(goal: goal),
                ),
              );
            },
            child: _buildGoalItem(goal),
          )),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection() {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 15)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Recent Achievements", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  AchievementsScreen()),
                  );
                },
                child: Text("View All"),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildAchievementBadge(FontAwesomeIcons.trophy, "7-Day Streak", "Mar 15", const Color(0xFFFFD700)),
                const SizedBox(width: 12),
                _buildAchievementBadge(FontAwesomeIcons.bolt, "Speed Record", "Mar 12", const Color(0xFF4DB6AC)),
                const SizedBox(width: 12),
                _buildAchievementBadge(FontAwesomeIcons.fire, "Calorie Burner", "Mar 10", Colors.orange),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalItem(Goal goal) {
    Color statusColor;
    String statusText;

    switch (goal.status) {
      case GoalStatus.complete:
        statusColor = const Color(0xFF4CAF50);
        statusText = "Complete";
        break;
      case GoalStatus.progress:
        statusColor = const Color(0xFFFFA000);
        statusText = "Progress";
        break;
      case GoalStatus.incomplete:
        statusColor = const Color(0xFFE53935);
        statusText = "Incomplete";
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: goal.color.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: FaIcon(goal.icon, color: goal.color, size: 16),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: Text(goal.title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15)),
          ),
          Expanded(
            flex: 3,
            child: Text("${goal.current}/${goal.target} ${goal.unit}",
                style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: 14)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withAlpha(_alphaFromOpacity(0.2)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              statusText,
              style: GoogleFonts.poppins(color: statusColor, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.05);
  }

  Widget _buildAchievementBadge(IconData icon, String title, String date, Color color) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: FaIcon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12),
            textAlign: TextAlign.center,
          ),
          Text(
            date,
            style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: GOAL DETAIL SCREEN
// ---------------------------------------------------------------------------

class GoalDetailScreen extends StatelessWidget {
  final Goal goal;

  const GoalDetailScreen({super.key, required this.goal});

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
          goal.title,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: goal.color.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      top: 20,
                      child: FaIcon(
                        goal.icon,
                        size: 80,
                        color: goal.color.withAlpha(_alphaFromOpacity(0.2)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${goal.current}/${goal.target}",
                            style: GoogleFonts.poppins(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: goal.color,
                            ),
                          ),
                          Text(
                            goal.unit,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              _buildProgressSection(),
              _buildHistorySection(),
          Column(
            children: [
              TextField(
                decoration: InputDecoration(
                  hintText: "Update progress...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {},
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AchievementUnlockedScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: goal.color,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Mark as Complete",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
            ],
          )            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Progress",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${(goal.progress * 100).toInt()}%",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: goal.color,
                      ),
                    ),
                    Text(
                      "of daily goal",
                      style: GoogleFonts.poppins(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: CircularProgressIndicator(
                        value: goal.progress,
                        strokeWidth: 8,
                        color: goal.color,
                        backgroundColor: Colors.grey[200],
                      ),
                    ),
                    Text(
                      "${(goal.progress * 100).toInt()}%",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildHistorySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "History",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
          ).animate().fadeIn(delay: 300.ms),
          const SizedBox(height: 12),
          _buildHistoryItem("Today", goal.current, goal.target, true),
          _buildHistoryItem("Yesterday", "78", goal.target, false),
          _buildHistoryItem("Mar 13", "82", goal.target, false),
          _buildHistoryItem("Mar 12", "95", goal.target, true),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String date, String value, String target, bool achieved) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(
            date,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(width: 16),
          Text(
            "$value / $target",
            style: GoogleFonts.poppins(color: Colors.grey[600]),
          ),
          const Spacer(),
          if (achieved)
            const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 16),
        ],
      ),
    ).animate().fadeIn().slideX();
  }


}

// ---------------------------------------------------------------------------
// SCREEN 3: WEEKLY GOALS SCREEN
// ---------------------------------------------------------------------------

class WeeklyGoalsScreen extends StatelessWidget {
  const WeeklyGoalsScreen({super.key});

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
          "Weekly Goals",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildWeekDay("Monday", 85, true),
              _buildWeekDay("Tuesday", 92, true),
              _buildWeekDay("Wednesday", 78, true),
              _buildWeekDay("Thursday", 45, false),
              _buildWeekDay("Friday", 30, false),
              _buildWeekDay("Saturday", 0, false),
              _buildWeekDay("Sunday", 0, false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeekDay(String day, int progress, bool completed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              day,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: progress / 100,
                  backgroundColor: Colors.grey[200],
                  valueColor: AlwaysStoppedAnimation(completed ? const Color(0xFF4CAF50) : const Color(0xFFFFA000)),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 4),
                Text(
                  "$progress%",
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (completed)
            const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 20),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: INCOMPLETE GOALS SCREEN
// ---------------------------------------------------------------------------

class IncompleteGoalsScreen extends StatelessWidget {
  const IncompleteGoalsScreen({super.key});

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
          "Incomplete Goals",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildIncompleteItem("Steps", "1453/2100", 0.69, const Color(0xFFFFA000)),
          _buildIncompleteItem("Karbo", "0/240", 0.0, const Color(0xFFE53935)),
          _buildIncompleteItem("Sleep", "2h 36m/08h", 0.32, const Color(0xFFFFA000)),
          _buildIncompleteItem("Water", "3/8 glasses", 0.37, const Color(0xFFFFA000)),
          _buildIncompleteItem("Exercise", "2/5 sessions", 0.4, const Color(0xFFFFA000)),
        ],
      ),
    );
  }

  Widget _buildIncompleteItem(String title, String value, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: NUTRITION DETAIL SCREEN
// ---------------------------------------------------------------------------

class NutritionDetailScreen extends StatelessWidget {
  const NutritionDetailScreen({super.key});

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
          "Nutrition Tracker",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4DB6AC), Color(0xFFC6FF00)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    const Text(
                      "Remaining Calories",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "346 kcal",
                      style: GoogleFonts.poppins(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              _buildMacroCard("Protein", "95g", "95g", 1.0, const Color(0xFF4CAF50)),
              _buildMacroCard("Carbs", "156g", "240g", 0.65, const Color(0xFFFFA000)),
              _buildMacroCard("Fats", "45g", "70g", 0.64, const Color(0xFFFFA000)),
              _buildMacroCard("Fiber", "18g", "25g", 0.72, const Color(0xFFFFA000)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacroCard(String name, String current, String target, double progress, Color color) {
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
              Text(
                name,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                "$current / $target",
                style: GoogleFonts.poppins(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: PROGRESS DETAIL SCREEN
// ---------------------------------------------------------------------------

class ProgressDetailScreen extends StatelessWidget {
  const ProgressDetailScreen({super.key});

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
          "Progress Overview",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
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
                            const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                            if (value.toInt() >= 0 && value.toInt() < days.length) {
                              return Text(days[value.toInt()]);
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true, interval: 20),
                      ),
                    ),
                    borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[300]!)),
                    lineBarsData: [
                      LineChartBarData(
                        spots: const [
                          FlSpot(0, 40), FlSpot(1, 55), FlSpot(2, 47),
                          FlSpot(3, 62), FlSpot(4, 58), FlSpot(5, 70),
                          FlSpot(6, 47),
                        ],
                        isCurved: true,
                        color: const Color(0xFF4DB6AC),
                        barWidth: 3,
                        dotData: FlDotData(show: true),
                        belowBarData: BarAreaData(show: true, color: const Color(0xFF4DB6AC).withAlpha(_alphaFromOpacity(0.1))),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              _buildStatCard("Average Progress", "47%", "↑5% from last week"),
              _buildStatCard("Best Day", "Friday", "70% achievement"),
              _buildStatCard("Consistency", "5/7 days", "71% streak"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle) {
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
              Text(
                title,
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Text(
            subtitle,
            style: GoogleFonts.poppins(color: Colors.green, fontSize: 12),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: ADD GOAL SCREEN
// ---------------------------------------------------------------------------

class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  final List<String> goalTypes = ["Steps", "Calories", "Protein", "Water", "Sleep", "Exercise"];
  String selectedType = "Steps";
  final TextEditingController targetController = TextEditingController();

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
        title: Text(
          "Add New Goal",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Goal Type",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
              ).animate().fadeIn(),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                children: goalTypes.map((type) => GestureDetector(
                  onTap: () => setState(() => selectedType = type),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selectedType == type ? const Color(0xFF4DB6AC) : Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      type,
                      style: GoogleFonts.poppins(
                        color: selectedType == type ? Colors.white : Colors.grey[700],
                        fontWeight: selectedType == type ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                )).toList(),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              Text(
                "Daily Target",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 8),

              TextField(
                controller: targetController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter target value",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  suffixText: selectedType == "Steps" ? "steps" :
                  selectedType == "Water" ? "glasses" :
                  selectedType == "Sleep" ? "hours" : "units",
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4DB6AC),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Create Goal",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: ACHIEVEMENTS SCREEN
// ---------------------------------------------------------------------------

class AchievementsScreen extends StatelessWidget {
   AchievementsScreen({super.key});

  final List<Achievement> achievements =  [
    Achievement(
      title: "7-Day Streak",
      description: "Completed goals for 7 consecutive days",
      date: "Mar 15, 2026",
      icon: FontAwesomeIcons.trophy,
      color: Color(0xFFFFD700),
    ),
    Achievement(
      title: "Speed Demon",
      description: "Reached step goal in record time",
      date: "Mar 12, 2026",
      icon: FontAwesomeIcons.bolt,
      color: Color(0xFF4DB6AC),
    ),
    Achievement(
      title: "Calorie Crusher",
      description: "Burned 2000+ calories in a day",
      date: "Mar 10, 2026",
      icon: FontAwesomeIcons.fire,
      color: Colors.orange,
    ),
    Achievement(
      title: "Protein Master",
      description: "Hit protein goal 5 days in a row",
      date: "Mar 8, 2026",
      icon: FontAwesomeIcons.bacon,
      color: Color(0xFF4CAF50),
    ),
    Achievement(
      title: "Early Bird",
      description: "Completed goals before 8 AM",
      date: "Mar 5, 2026",
      icon: FontAwesomeIcons.sun,
      color: Color(0xFFFFEB3B),
    ),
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
        title: Text(
          "Achievements",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AchievementDetailScreen(achievement: achievement),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: achievement.color.withAlpha(_alphaFromOpacity(0.2)),
                      shape: BoxShape.circle,
                    ),
                    child: FaIcon(
                      achievement.icon,
                      color: achievement.color,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          achievement.title,
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          achievement.description,
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          achievement.date,
                          style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey[400]),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ),
          ).animate().fadeIn(delay: (index * 50).ms).slideX();
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 9: ACHIEVEMENT DETAIL SCREEN
// ---------------------------------------------------------------------------

class AchievementDetailScreen extends StatelessWidget {
  final Achievement achievement;

  const AchievementDetailScreen({super.key, required this.achievement});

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
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: achievement.color.withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: FaIcon(
                achievement.icon,
                size: 80,
                color: achievement.color,
              ),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            Text(
              achievement.title,
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            Text(
              achievement.description,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: achievement.color.withAlpha(_alphaFromOpacity(0.1)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Earned on ${achievement.date}",
                style: GoogleFonts.poppins(
                  color: achievement.color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: achievement.color,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Share Achievement",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 10: CALENDAR SCREEN
// ---------------------------------------------------------------------------

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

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
          "Calendar",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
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
                    "March 2026",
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
                    itemCount: 35,
                    itemBuilder: (context, index) {
                      int day = index + 1;
                      bool hasGoal = day == 15 || day == 12 || day == 10;
                      return Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: hasGoal ? const Color(0xFF4DB6AC).withAlpha(_alphaFromOpacity(0.1)) : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            "$day",
                            style: GoogleFonts.poppins(
                              fontWeight: hasGoal ? FontWeight.bold : FontWeight.normal,
                              color: hasGoal ? const Color(0xFF4DB6AC) : Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Statistics",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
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
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 100,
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
                      leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
                    ),
                    gridData: FlGridData(show: true, drawVerticalLine: false),
                    borderData: FlBorderData(show: false),
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 85, color: const Color(0xFF4DB6AC), width: 15)]),
                      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 92, color: const Color(0xFF4DB6AC), width: 15)]),
                      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 78, color: const Color(0xFF4DB6AC), width: 15)]),
                      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 45, color: const Color(0xFFFFA000), width: 15)]),
                      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 30, color: const Color(0xFFE53935), width: 15)]),
                      BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 65, color: const Color(0xFFFFA000), width: 15)]),
                      BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 70, color: const Color(0xFFFFA000), width: 15)]),
                    ],
                  ),
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              _buildStatCard2("Total Goals Completed", "24", "This month"),
              _buildStatCard2("Average Daily Progress", "67%", "+5% from last month"),
              _buildStatCard2("Current Streak", "5 days", "Best: 12 days"),
              _buildStatCard2("Achievements", "8", "4 more to next level"),
            ],
          ),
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
              Text(
                title,
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Text(
            subtitle,
            style: GoogleFonts.poppins(color: Colors.green, fontSize: 12),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 12: ACHIEVEMENT UNLOCKED SCREEN
// ---------------------------------------------------------------------------

class AchievementUnlockedScreen extends StatelessWidget {
  const AchievementUnlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFF4DB6AC).withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: const FaIcon(
                FontAwesomeIcons.trophy,
                size: 80,
                color: Color(0xFFFFD700),
              ),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            const Text(
              "Achievement Unlocked!",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            const Text(
              "Goal Master",
              style: TextStyle(fontSize: 20, color: Color(0xFF4DB6AC), fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 8),

            const Text(
              "You've completed all daily goals!",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const GoalTrackerScreen()),
                        (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4DB6AC),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Continue",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}