import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS & ENUMS
// ---------------------------------------------------------------------------

enum WorkoutFilter { firstWeek, lastWeek, thisMonth, lastMonth, improvement }

enum MealType { breakfast, lunch, dinner, snack }

class ExerciseStep {
  final String title;
  final String duration;
  final IconData icon;

  const ExerciseStep({required this.title, required this.duration, required this.icon});
}

// ---------------------------------------------------------------------------
// SCREEN 1: PLAN PROGRESS (MAIN HUB)
// ---------------------------------------------------------------------------

class PlanProgressScreen extends StatelessWidget {
  const PlanProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF9D65FF);
    const Color limeAccent = Color(0xFFD0FD3E);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: true, // Functional back button
        centerTitle: true,
        leading: BackButton(),
        title: Text(
          "Plan Progress",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(duration: 400.ms),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.clockRotateLeft, size: 18, color: Colors.black),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutHistoryScreen())),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileSettingsScreen())),
              child: const CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TOP STATS CARD -> Navigates to Analytics
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const BodyAnalyticsScreen())),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Current Progress", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                            Text("Week 4: 85%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20)),
                            const SizedBox(height: 12),
                            Text("Tap to view full body analytics", style: GoogleFonts.poppins(color: primaryPurple, fontSize: 11, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: CircularProgressIndicator(
                          value: 0.85,
                          strokeWidth: 8,
                          color: primaryPurple,
                          backgroundColor: primaryPurple.withValues(alpha: 0.1),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn().slideX(),

              const SizedBox(height: 16),

              // GRID NAVIGATION
              Row(
                children: [
                  Expanded(
                    child: _HubActionCard(
                      title: "Active Process",
                      subtitle: "12 mins left",
                      icon: FontAwesomeIcons.arrowsSpin,
                      color: primaryPurple,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProcessScreen())),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _HubActionCard(
                      title: "Nutrition Plan",
                      subtitle: "1240 kcal left",
                      icon: FontAwesomeIcons.appleWhole,
                      color: Colors.orangeAccent,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionTrackingScreen())),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),
              _buildSectionTitle("Daily Goals"),

              // CALORIES CARD -> Navigates to Nutrition
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionTrackingScreen())),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Calories Burned", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                          const FaIcon(FontAwesomeIcons.fire, color: Colors.redAccent, size: 16),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 120,
                        child: BarChart(
                          BarChartData(
                            alignment: BarChartAlignment.spaceAround,
                            maxY: 20,
                            barTouchData: BarTouchData(enabled: false),
                            titlesData: const FlTitlesData(show: false),
                            gridData: const FlGridData(show: false),
                            borderData: FlBorderData(show: false),
                            barGroups: List.generate(7, (i) => BarChartGroupData(
                              x: i,
                              barRods: [BarChartRodData(toY: (i + 5).toDouble(), color: limeAccent, width: 15, borderRadius: BorderRadius.circular(4))],
                            )),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 16),

              // INSIGHTS CARD -> Navigates to Insights
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TrainerInsightsScreen())),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: limeAccent,
                        child: Icon(Icons.lightbulb_outline, color: Colors.black),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Trainer Insights", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text("3 new tips for recovery", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                    ],
                  ),
                ),
              ).animate().slideY(begin: 0.5),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 7, bottom: 8),
      child: Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}

class _HubActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _HubActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withValues(alpha: 0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FaIcon(icon, color: color, size: 22),
            const SizedBox(height: 16),
            Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(subtitle, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: BODY ANALYTICS
// ---------------------------------------------------------------------------

class BodyAnalyticsScreen extends StatelessWidget {
  const BodyAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: Text("Body Analytics", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18))),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(16),
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
                ),
                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    lineBarsData: [
                      LineChartBarData(
                        spots: const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 3.5), FlSpot(3, 5), FlSpot(4, 4)],
                        isCurved: true,
                        color: const Color(0xFF9D65FF),
                        barWidth: 4,
                        dotData: const FlDotData(show: false),
                        belowBarData: BarAreaData(show: true, color: const Color(0xFF9D65FF).withValues(alpha: 0.1)),
                      ),
                    ],
                  ),
                ),
              ).animate().scale(),
              const SizedBox(height: 16),
              _buildMetricTile("Body Fat", "18.2%", Colors.orangeAccent),
              _buildMetricTile("Muscle Mass", "64.5 kg", Colors.blueAccent),
              _buildMetricTile("Water", "62%", Colors.cyan),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricTile(String label, String val, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: color, fontSize: 16)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: PROCESS (ACTIVE WORKOUT)
// ---------------------------------------------------------------------------

class ProcessScreen extends StatefulWidget {
  const ProcessScreen({super.key});

  @override
  State<ProcessScreen> createState() => ProcessScreenState();
}

class ProcessScreenState extends State<ProcessScreen> {
  double weight = 22.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: const Text("Workout Session")),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: const DecorationImage(image: NetworkImage("https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1000"), fit: BoxFit.cover),
                ),
              ),
            ).animate().fadeIn(),
            const SizedBox(height: 24),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)]),
              child: Column(
                children: [
                  Text("Dumbbell Press", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("Set 3 of 4 • 12 Reps", style: GoogleFonts.poppins(color: Colors.grey)),
                  const SizedBox(height: 20),
                  Text("${weight.toStringAsFixed(1)} kg", style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: const Color(0xFF9D65FF))),
                  Slider(
                    value: weight,
                    min: 5,
                    max: 50,
                    activeColor: const Color(0xFF9D65FF),
                    onChanged: (v) => setState(() => weight = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: () => Navigator.pop(context),
                child: const Text("Finish Exercise", style: TextStyle(color: Color(0xFFD0FD3E), fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: NUTRITION TRACKING
// ---------------------------------------------------------------------------

class NutritionTrackingScreen extends StatelessWidget {
  const NutritionTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: const Text("Nutrition Tracker")),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(24)),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Daily Intake", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                          Text("1,240 / 2,100 kcal", style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 60, height: 60,
                      child: PieChart(PieChartData(sections: [
                        PieChartSectionData(value: 60, color: const Color(0xFFD0FD3E), radius: 8, showTitle: false),
                        PieChartSectionData(value: 40, color: Colors.white24, radius: 8, showTitle: false),
                      ])),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildMealTile("Breakfast", "Oatmeal with Berries", "320 kcal"),
              _buildMealTile("Lunch", "Grilled Salmon & Quinoa", "540 kcal"),
              _buildMealTile("Snack", "Protein Shake", "180 kcal"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealTile(String type, String name, String cal) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(type, style: const TextStyle(fontSize: 12, color: Colors.grey)), Text(name, style: const TextStyle(fontWeight: FontWeight.bold))]),
          Text(cal, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
        ],
      ),
    ).animate().fadeIn();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: TRAINER INSIGHTS
// ---------------------------------------------------------------------------

class TrainerInsightsScreen extends StatelessWidget {
  const TrainerInsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: const Text("Expert Insights")),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          _buildInsightCard("Optimal Recovery", "Learn how to reduce soreness after HIIT.", Icons.healing, Colors.purple),
          _buildInsightCard("Hydration Tips", "Why 3L of water is your secret weapon.", Icons.water_drop, Colors.blue),
          _buildInsightCard("Sleep & Growth", "The science of building muscle while resting.", Icons.nightlight_round, Colors.indigo),
        ],
      ),
    );
  }

  Widget _buildInsightCard(String t, String s, IconData i, Color c) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)]),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: c.withValues(alpha: 0.1), child: Icon(i, color: c)),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), Text(s, style: TextStyle(fontSize: 12, color: Colors.grey[600]))])),
        ],
      ),
    ).animate().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: WORKOUT HISTORY
// ---------------------------------------------------------------------------

class WorkoutHistoryScreen extends StatelessWidget {
  const WorkoutHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: const Text("Workout Log")),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
            child: Row(
              children: [
                Column(children: [Text("1$index", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const Text("OCT", style: TextStyle(fontSize: 10, color: Colors.grey))]),
                const SizedBox(width: 20),
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Upper Body Blast", style: TextStyle(fontWeight: FontWeight.bold)), Text("45 mins • 520 kcal", style: TextStyle(fontSize: 12, color: Colors.grey))])),
                const Icon(Icons.check_circle, color: Color(0xFFD0FD3E)),
              ],
            ),
          ).animate().fadeIn(delay: (index * 100).ms);
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: PROFILE SETTINGS
// ---------------------------------------------------------------------------

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, title: const Text("My Profile")),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
              ),
            ).animate().scale(),
            const SizedBox(height: 16),
            Text("Marcus Rodriguez", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Elite Member since 2023", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 30),
            _settingsTile("Edit Profile", Icons.person_outline),
            _settingsTile("Notifications", Icons.notifications_none),
            _settingsTile("Connected Devices", Icons.watch_outlined),
            _settingsTile("Subscription", Icons.star_outline),
            const Spacer(),
            TextButton(onPressed: () {}, child: const Text("Log Out", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold))),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _settingsTile(String t, IconData i) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Row(
        children: [
          Icon(i, size: 20, color: Colors.black87),
          const SizedBox(width: 16),
          Text(t, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          const Icon(Icons.chevron_right, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// CUSTOM ARCS PAINTER
// ---------------------------------------------------------------------------

class ArcPainter extends CustomPainter {
  final Color c1;
  final Color c2;
  ArcPainter(this.c1, this.c2);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()..color = c1..strokeWidth = 10..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final paint2 = Paint()..color = c2..strokeWidth = 10..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    final rect1 = Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: 40);
    final rect2 = Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: 28);
    canvas.drawArc(rect1, -3.14 / 2, 4.5, false, paint1);
    canvas.drawArc(rect2, -3.14 / 2, 3.2, false, paint2);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}