import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Enums following lowercase property naming conventions ---
enum ActivityCategory { cardio, strength, yoga, hiit }

enum Status { pending, inProgress, completed }

// --- Constants ---
const Color kPrimaryOrange = Color(0xFFFF7E55);
const Color kDarkGrey = Color(0xFF323B45);
const String kProfileImg = "https://randomuser.me/api/portraits/men/11.jpg";

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY ACTIVITY (EXPANDED DATA)
// ---------------------------------------------------------------------------

class DailyActivityScreen extends StatefulWidget {
  const DailyActivityScreen({super.key});

  @override
  State<DailyActivityScreen> createState() => DailyActivityScreenState();
}

class DailyActivityScreenState extends State<DailyActivityScreen> {
  int waterGlasses = 5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).maybePop(),
        ).animate().fadeIn().slideX(begin: -0.5),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hi, Khondokar!", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
            Text("Your health is looking great today", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          ],
        ),
        actions: [
          _NotificationBadge(onTap: () {}),
          const SizedBox(width: 14),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14), // Uniform screen-level padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _DateSelectorStrip().animate().fadeIn(delay: 100.ms),
            const SizedBox(height: 10),

            // Main Step Progress Card
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20)],
              ),
              child: Row(
                children: [
                  _MainProgressRing(progress: 0.72, steps: "8,432"),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SmallMetricRow(label: "Goal", val: "12,000", color: kPrimaryOrange),
                        const Divider(height: 20),
                        _SmallMetricRow(label: "Calories", val: "450 kcal", color: Colors.redAccent),
                        const Divider(height: 20),
                        _SmallMetricRow(label: "Distance", val: "5.2 km", color: Colors.blueAccent),
                      ],
                    ),
                  )
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),

            const SizedBox(height: 4),

            // Heart Rate & Sleep Grid
            Row(
              children: [
                Expanded(
                  child: _HeartRateCard(
                    bpm: "72",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutStatsScreen())),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: _SleepQualityCard(
                    hours: "7.5h",
                    quality: "Good",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivityDetailScreen())),
                  ),
                ),
              ],
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 8),

            // Water Intake Tracker
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.1)),
              ),
              child: Row(
                children: [
                  const Icon(FontAwesomeIcons.droplet, color: Colors.blue),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Water Intake", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text("$waterGlasses / 8 glasses today", style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                  _CounterBtn(icon: Icons.add, onTap: () => setState(() => waterGlasses++)),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms),

            const SizedBox(height: 8),

            _SectionHeader(title: "Weekly Overview", onAction: () {}),

            // Stats Chart
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
              ),
              child: SizedBox(
                height: 180,
                child: BarChart(
                  BarChartData(
                    gridData: const FlGridData(show: false),
                    titlesData: const FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),
                    barGroups: List.generate(7, (i) => BarChartGroupData(
                      x: i,
                      barRods: [BarChartRodData(toY: (i + 3) * 1.5, color: i == 4 ? kPrimaryOrange : kDarkGrey.withValues(alpha: 0.2), width: 14, borderRadius: BorderRadius.circular(4))],
                    )),
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 800.ms),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutLibraryScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kDarkGrey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Plan My Workout", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: ACTIVITY DETAIL
// ---------------------------------------------------------------------------

class ActivityDetailScreen extends StatelessWidget {
  const ActivityDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Activity Analytics", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Daily Efficiency", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      const Icon(Icons.auto_graph, color: Colors.green),
                    ],
                  ),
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
                            spots: const [FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 2), FlSpot(3, 5), FlSpot(4, 3), FlSpot(5, 4)],
                            isCurved: true,
                            color: kPrimaryOrange,
                            barWidth: 4,
                            belowBarData: BarAreaData(show: true, color: kPrimaryOrange.withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 16),
            _HistoryTile(time: "08:15 AM", activity: "High Intensity Cardio", distance: "45 mins"),
            _HistoryTile(time: "12:30 PM", activity: "Yoga Flow", distance: "20 mins"),
            _HistoryTile(time: "06:45 PM", activity: "Evening Stroll", distance: "1.2 km"),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT STATS
// ---------------------------------------------------------------------------

class WorkoutStatsScreen extends StatelessWidget {
  const WorkoutStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Breakdown", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: Column(
                children: [
                  _BreakdownRow(label: "Cardio", color: Colors.orange, val: 0.45, percent: "45%"),
                  _BreakdownRow(label: "Strength", color: Colors.blue, val: 0.35, percent: "35%"),
                  _BreakdownRow(label: "Mindfulness", color: Colors.green, val: 0.20, percent: "20%"),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            const SizedBox(height: 24),
            _SectionHeader(title: "My Badges", onAction: () {}),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _Badge(icon: FontAwesomeIcons.bolt, label: "Fast Learner"),
                _Badge(icon: FontAwesomeIcons.fire, label: "Streak King"),
                _Badge(icon: FontAwesomeIcons.medal, label: "Early Bird"),
              ],
            ).animate().fadeIn(delay: 200.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WORKOUT LIBRARY
// ---------------------------------------------------------------------------

class WorkoutLibraryScreen extends StatelessWidget {
  const WorkoutLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Library", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: 4,
        itemBuilder: (context, index) {
          final titles = ["Chest & Triceps", "Power Yoga", "HIIT Cardio", "Lower Body"];
          final levels = ["Advanced", "Beginner", "Intermediate", "Intermediate"];
          final images = [
            "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=500",
            "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=500",
            "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=500",
            "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=500"
          ];

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActiveSessionScreen())),
              leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(images[index], width: 60, height: 60, fit: BoxFit.cover)),
              title: Text(titles[index], style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              subtitle: Text(levels[index], style: const TextStyle(fontSize: 12, color: Colors.grey)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            ),
          ).animate().fadeIn(delay: (index * 100).ms).slideX();
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: ACTIVE SESSION
// ---------------------------------------------------------------------------

class ActiveSessionScreen extends StatelessWidget {
  const ActiveSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("In Progress"),
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Bicep Curls", style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold)),
              const Text("Set 2 of 3 • 12 Reps", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 60),
              const CircleAvatar(
                radius: 100,
                backgroundColor: kPrimaryOrange,
                child: Icon(Icons.play_arrow, size: 80, color: Colors.white),
              ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2.seconds),
              const SizedBox(height: 60),
              SizedBox(
                width: 200,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SessionSummaryScreen())),
                  style: ElevatedButton.styleFrom(backgroundColor: kDarkGrey, shape: const StadiumBorder()),
                  child: const Text("Finish Session", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: SESSION SUMMARY
// ---------------------------------------------------------------------------

class SessionSummaryScreen extends StatelessWidget {
  const SessionSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 100).animate().scale(),
              const SizedBox(height: 24),
              Text("Workout Complete!", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
              const Text("You are 1 step closer to your goal", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _SummaryMetric(val: "45m", label: "Time"),
                    _SummaryMetric(val: "320", label: "Kcal"),
                    _SummaryMetric(val: "140", label: "Avg BPM"),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              TextButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: Text("Back to Dashboard", style: GoogleFonts.poppins(color: kPrimaryOrange, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HELPER UI COMPONENTS
// ---------------------------------------------------------------------------

class _NotificationBadge extends StatelessWidget {
  final VoidCallback onTap;
  const _NotificationBadge({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)]),
        child: const Icon(Icons.notifications_none, size: 20, color: Colors.black),
      ),
    );
  }
}

class _MainProgressRing extends StatelessWidget {
  final double progress;
  final String steps;
  const _MainProgressRing({required this.progress, required this.steps});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120, width: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(value: progress, strokeWidth: 10, color: kPrimaryOrange, backgroundColor: kPrimaryOrange.withValues(alpha: 0.1), strokeCap: StrokeCap.round),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(steps, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
              const Text("Steps", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

class _SmallMetricRow extends StatelessWidget {
  final String label, val;
  final Color color;
  const _SmallMetricRow({required this.label, required this.val, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
      ],
    );
  }
}

class _HeartRateCard extends StatelessWidget {
  final String bpm;
  final VoidCallback onTap;
  const _HeartRateCard({required this.bpm, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(FontAwesomeIcons.heartPulse, color: Colors.redAccent, size: 18),
            const SizedBox(height: 12),
            Text(bpm, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("BPM", style: TextStyle(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _SleepQualityCard extends StatelessWidget {
  final String hours, quality;
  final VoidCallback onTap;
  const _SleepQualityCard({required this.hours, required this.quality, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(FontAwesomeIcons.moon, color: Colors.indigo, size: 18),
            const SizedBox(height: 12),
            Text(hours, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(quality, style: const TextStyle(fontSize: 10, color: Colors.green, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _CounterBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CounterBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
        child: Icon(icon, size: 16, color: Colors.blue),
      ),
    );
  }
}

class _DateSelectorStrip extends StatelessWidget {
  const _DateSelectorStrip();

  @override
  Widget build(BuildContext context) {
    final days = ["Sat", "Mon", "Tue", "Wed", "Thu"];
    final dates = ["15", "16", "17", "18", "19"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(5, (index) {
        bool selected = index == 0;
        return Container(
          width: 60, padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? kPrimaryOrange : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [if (!selected) BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
          ),
          child: Column(
            children: [
              Text(days[index], style: TextStyle(color: selected ? Colors.white70 : Colors.grey, fontSize: 12)),
              Text(dates[index], style: TextStyle(color: selected ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
        );
      }),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label, percent;
  final Color color;
  final double val;
  const _BreakdownRow({required this.label, required this.color, required this.val, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label, style: const TextStyle(fontSize: 14))),
          Expanded(flex: 5, child: LinearProgressIndicator(value: val, color: color, backgroundColor: const Color(0xFFF5F5F5), minHeight: 6)),
          const SizedBox(width: 12),
          Text(percent, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Badge({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 25, backgroundColor: kPrimaryOrange.withValues(alpha: 0.1), child: Icon(icon, color: kPrimaryOrange, size: 20)),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onAction;
  const _SectionHeader({required this.title, required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: onAction, child: const Text("View All", style: TextStyle(color: Colors.grey))),
        ],
      ),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final String time, activity, distance;
  const _HistoryTile({required this.time, required this.activity, required this.distance});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Text(time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        title: Text(activity, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
        trailing: Text(distance, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kPrimaryOrange)),
      ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  final String val, label;
  const _SummaryMetric({required this.val, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(val, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }
}