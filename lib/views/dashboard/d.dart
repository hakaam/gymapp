import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for opacity replacement

// ---------------------------------------------------------------------------
// ENUMS & MODELS
// ---------------------------------------------------------------------------

enum MetricType { heartRate, calories, steps, sleep }

class HealthMetric {
  final MetricType type;
  final String value;
  final String unit;
  final double progress; // 0.0 to 1.0
  final Color color;
  final IconData icon;

  HealthMetric({
    required this.type,
    required this.value,
    required this.unit,
    required this.progress,
    required this.color,
    required this.icon,
  });
}

class ActivitySession {
  final String title;
  final String subtitle;
  final String time;
  final String imageUrl;
  final bool isCompleted;

  ActivitySession({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.imageUrl,
    this.isCompleted = false,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: HEALTH DASHBOARD
// ---------------------------------------------------------------------------

class HealthDashboardScreen extends StatelessWidget {
  const HealthDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Theme Colors
    const Color kPrimaryGreen = Color(0xFFD0FD3E);
    const Color kDarkText = Color(0xFF1E272E);

    // Dummy Data
    final metrics = [
      HealthMetric(
        type: MetricType.heartRate,
        value: "98",
        unit: "bpm",
        progress: 0.75,
        color: const Color(0xFFFF6B6B),
        icon: FontAwesomeIcons.heartPulse,
      ),
      HealthMetric(
        type: MetricType.calories,
        value: "860",
        unit: "kcal",
        progress: 0.60,
        color: const Color(0xFFFF9F43),
        icon: FontAwesomeIcons.fire,
      ),
      HealthMetric(
        type: MetricType.steps,
        value: "7,230",
        unit: "steps",
        progress: 0.85,
        color: const Color(0xFF54A0FF),
        icon: FontAwesomeIcons.shoePrints,
      ),
      HealthMetric(
        type: MetricType.sleep,
        value: "6h 30m",
        unit: "sleep",
        progress: 0.50,
        color: const Color(0xFF5F27CD),
        icon: FontAwesomeIcons.moon,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ).animate().scale(delay: 200.ms),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello, Alex", style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey)),
                Text(
                  "Keep Moving!",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkText),
                ),
              ],
            ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.1),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
              ],
            ),
            child: const Icon(Icons.notifications_none, color: kDarkText),
          ).animate().scale(delay: 400.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner -> Navigates to WorkoutChallengeScreen
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutChallengeScreen())),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kDarkText,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: kDarkText.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8)),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: kPrimaryGreen,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "NEW",
                              style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: kDarkText),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Full Body Workout Challenge",
                            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Start your journey today",
                            style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "Start Now",
                              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: kDarkText),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: Stack(
                        children: [
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: CircleAvatar(
                              radius: 40,
                              backgroundColor: kPrimaryGreen.withValues(alpha: 0.2),
                            ),
                          ),
                          Image.network("https://cdn-icons-png.flaticon.com/512/2548/2548535.png"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn().slideY(begin: 0.1),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Text(
                "Health Metrics",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkText),
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 12),

            // Metrics Grid -> Navigates to MetricDetailScreen
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                final metric = metrics[index];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => MetricDetailScreen(metric: metric))),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: metric.color.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: FaIcon(metric.icon, color: metric.color, size: 18),
                            ),
                            Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey.withValues(alpha: 0.5)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              metric.value,
                              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: kDarkText),
                            ),
                            Text(
                              metric.unit.toUpperCase(),
                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${(metric.progress * 100).toInt()}% Goal",
                              style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
                            ),
                            const SizedBox(height: 6),
                            LinearProgressIndicator(
                              value: metric.progress,
                              backgroundColor: metric.color.withValues(alpha: 0.1),
                              color: metric.color,
                              minHeight: 6,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: (index * 100 + 300).ms).scale(),
                );
              },
            ),

            const SizedBox(height: 20),

            // Recent Activity Header -> Navigates to ActivityHistoryScreen
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Recent Activity", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kDarkText)),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ActivityHistoryScreen())),
                    child: Text("See all", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms),

            const SizedBox(height: 10),

            _buildActivityTile(context, "Morning Yoga", "30 mins • Low Intensity", "07:00 AM", true).animate().slideX(begin: 0.1, delay: 700.ms),
            _buildActivityTile(context, "Evening Run", "5 km • High Intensity", "06:30 PM", false).animate().slideX(begin: 0.1, delay: 800.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTile(BuildContext context, String title, String subtitle, String time, bool completed) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SessionDetailScreen())),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F0F0),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.fitness_center, color: Colors.black54),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold)),
                  Text(subtitle, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(time, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 4),
                if (completed)
                  const Icon(Icons.check_circle, color: Color(0xFFD0FD3E), size: 16)
                else
                  const Icon(Icons.circle_outlined, color: Colors.grey, size: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: WORKOUT CHALLENGE (Navigated from Banner)
// ---------------------------------------------------------------------------

class WorkoutChallengeScreen extends StatelessWidget {
  const WorkoutChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 350,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://images.unsplash.com/photo-1534438327276-14e5300c3a48?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 16,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Full Body Challenge", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _tag(Icons.timer, "45 Min"),
                      const SizedBox(width: 12),
                      _tag(Icons.local_fire_department, "600 Kcal"),
                      const SizedBox(width: 12),
                      _tag(Icons.bolt, "High Intensity"),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text("Rounds", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _buildExerciseTile(1, "Burpees", "20 reps", Colors.orange),
                  _buildExerciseTile(2, "Squat Jumps", "30 reps", Colors.blue),
                  _buildExerciseTile(3, "Push Ups", "15 reps", Colors.purple),
                  _buildExerciseTile(4, "Plank", "60 sec", Colors.green),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Text("Start Workout", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tag(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.grey),
        const SizedBox(width: 4),
        Text(text, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildExerciseTile(int number, String title, String subtitle, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(child: Text("$number", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: color))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const Icon(Icons.play_circle_fill, color: Colors.black, size: 28),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: METRIC DETAIL (Navigated from Grid)
// ---------------------------------------------------------------------------

class MetricDetailScreen extends StatelessWidget {
  final HealthMetric metric;

  const MetricDetailScreen({super.key, required this.metric});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Metric Details", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: metric.color,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: metric.color.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                        child: FaIcon(metric.icon, color: Colors.white, size: 20),
                      ),
                      Text("Today", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(metric.value, style: GoogleFonts.poppins(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
                  Text(metric.unit.toUpperCase(), style: GoogleFonts.poppins(fontSize: 14, color: Colors.white70)),
                ],
              ),
            ).animate().scale(),

            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Trends", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 3.5), FlSpot(3, 5), FlSpot(4, 4), FlSpot(5, 6), FlSpot(6, 5.5)],
                            isCurved: true,
                            color: metric.color,
                            barWidth: 4,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(show: true, color: metric.color.withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: _statBox("Average", "85", metric.color).animate().slideX(begin: -0.1)),
                const SizedBox(width: 14),
                Expanded(child: _statBox("Max", "120", metric.color).animate().slideX(begin: 0.1)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String label, String value, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: ACTIVITY HISTORY (List)
// ---------------------------------------------------------------------------

class ActivityHistoryScreen extends StatelessWidget {
  const ActivityHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = [
      ActivitySession(title: "Morning Run", subtitle: "5.2 km in 30 mins", time: "Feb 22", imageUrl: "https://images.unsplash.com/photo-1552674605-1e951320db40?q=80&w=400", isCompleted: true),
      ActivitySession(title: "Gym Session", subtitle: "Upper Body • 45 mins", time: "Feb 21", imageUrl: "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?q=80&w=400", isCompleted: true),
      ActivitySession(title: "Yoga", subtitle: "Relaxation • 20 mins", time: "Feb 20", imageUrl: "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=400", isCompleted: false),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("History", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SessionDetailScreen())),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(item.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(item.subtitle, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: item.isCompleted ? const Color(0xFFD0FD3E).withValues(alpha: 0.3) : Colors.red.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item.isCompleted ? "Completed" : "Incomplete",
                            style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: item.isCompleted ? Colors.black : Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Text(item.time, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: (index * 150).ms).slideX(),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: SESSION DETAIL (Navigated from History/Recent)
// ---------------------------------------------------------------------------

class SessionDetailScreen extends StatelessWidget {
  const SessionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Session Details", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Map Placeholder
            Container(
              height: 250,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: const DecorationImage(
                  image: NetworkImage("https://images.unsplash.com/photo-1524661135-423995f22d0b?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80"),
                  fit: BoxFit.cover,
                ),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: Center(
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.location_on, color: Colors.red),
                ),
              ),
            ).animate().scale(),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(child: _sessionStat("Distance", "5.2 km", Colors.blue)),
                const SizedBox(width: 14),
                Expanded(child: _sessionStat("Duration", "30:00", Colors.orange)),
                const SizedBox(width: 14),
                Expanded(child: _sessionStat("Calories", "320", Colors.red)),
              ],
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 24),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Splits", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  _splitRow("1 km", "5:30"),
                  const Divider(),
                  _splitRow("2 km", "5:25"),
                  const Divider(),
                  _splitRow("3 km", "5:40"),
                  const Divider(),
                  _splitRow("4 km", "5:20"),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _sessionStat(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Text(value, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _splitRow(String km, String time) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(km, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          Text(time, style: GoogleFonts.poppins(color: Colors.grey)),
        ],
      ),
    );
  }
}