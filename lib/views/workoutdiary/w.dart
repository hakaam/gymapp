import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// ENUMS & MODELS
// ---------------------------------------------------------------------------

enum WorkoutState { pending, completed, inProgress }

enum IntensityLevel { low, moderate, high }

enum TimerPhase { work, rest, complete }

// ---------------------------------------------------------------------------
// SCREEN 1: WORKOUT DIARY (MAIN HUB)
// ---------------------------------------------------------------------------

class WorkoutDiaryScreen extends StatefulWidget {
  const WorkoutDiaryScreen({super.key});

  @override
  State<WorkoutDiaryScreen> createState() => WorkoutDiaryScreenState();
}

class WorkoutDiaryScreenState extends State<WorkoutDiaryScreen> {
  int selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    const Color neonLime = Color(0xFFD0FD3E);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          "Workout Diary",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.chartLine, size: 18, color: Colors.black),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PerformanceAnalyticsScreen()),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 14.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9.0),
        child: Column(
          children: [
            _buildTabSwitcher().animate().fadeIn().slideX(begin: -0.2),
            const SizedBox(height: 24),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ExerciseLibraryScreen()),
              ),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFC7E5F1),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.network(
                            "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=800",
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Container(
                          height: 60,
                          width: 60,
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 36),
                        ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2.seconds),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Abs Specialist", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                              Text("Current Session: 12:40", style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54)),
                            ],
                          ),
                          const FaIcon(FontAwesomeIcons.expand, size: 18),
                        ],
                      ),
                    )
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).scale(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildStatCard("Kcal", "450", FontAwesomeIcons.fire, Colors.orange),
                _buildStatCard("BPM", "112", Icons.favorite, Colors.redAccent),
              ],
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TimerSetupScreen()),
              ),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.timer_outlined, color: neonLime, size: 28),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Interval Timer", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text("Setup HIIT intervals", style: GoogleFonts.poppins(color: Colors.white60, fontSize: 11)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabSwitcher() {
    final List<String> tabs = ["Routine", "Timer", "Analytic"];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(tabs.length, (index) {
          bool isActive = index == selectedTabIndex;
          return GestureDetector(
            onTap: () => setState(() => selectedTabIndex = index),
            child: AnimatedContainer(
              duration: 300.ms,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: isActive ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(25),
                boxShadow: isActive ? [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)] : [],
              ),
              child: Text(
                tabs[index],
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: isActive ? Colors.black : Colors.black45,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildStatCard(String label, String val, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FaIcon(icon, color: color, size: 18),
            const SizedBox(height: 12),
            Text(val, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: PERFORMANCE ANALYTICS
// ---------------------------------------------------------------------------

class PerformanceAnalyticsScreen extends StatelessWidget {
  const PerformanceAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text("Performance", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              height: 250,
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Weekly Intensity", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 20),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: List.generate(7, (i) => BarChartGroupData(x: i, barRods: [BarChartRodData(toY: (i + 3) * 2, color: const Color(0xFF1A1A1A), width: 14, borderRadius: BorderRadius.circular(4))])),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().scale(),
            const SizedBox(height: 24),
            _buildLogItem("Pushup Session", "300 reps", "+45 kcal", Colors.blue),
            _buildLogItem("Morning Yoga", "45 mins", "+120 kcal", Colors.purple),
            _buildLogItem("Cycling", "12 km", "+450 kcal", Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _buildLogItem(String title, String sub, String val, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(Icons.fitness_center, color: color, size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                Text(sub, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.green)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: EXERCISE LIBRARY
// ---------------------------------------------------------------------------

class ExerciseLibraryScreen extends StatelessWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text("Exercise Library", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14.0),
        itemCount: 6,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network("https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=200", width: 80, height: 80, fit: BoxFit.cover),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Full Body Stretch", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text("10 mins • Beginner", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ).animate().fadeIn(delay: (index * 100).ms).slideX();
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: INTERVAL TIMER SETUP
// ---------------------------------------------------------------------------

class TimerSetupScreen extends StatefulWidget {
  const TimerSetupScreen({super.key});

  @override
  State<TimerSetupScreen> createState() => _TimerSetupScreenState();
}

class _TimerSetupScreenState extends State<TimerSetupScreen> {
  int workTime = 40;
  int restTime = 20;
  int rounds = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent, title: const Text("Timer Setup")),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            _buildSettingCard("Work Time", workTime, "sec", (v) => setState(() => workTime = v), Colors.orange),
            _buildSettingCard("Rest Time", restTime, "sec", (v) => setState(() => restTime = v), Colors.blue),
            _buildSettingCard("Total Rounds", rounds, "sets", (v) => setState(() => rounds = v), Colors.purple),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A1A1A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ActiveTimerScreen(work: workTime, rest: restTime, rounds: rounds)),
                ),
                child: Text("START HIIT", style: GoogleFonts.poppins(color: const Color(0xFFD0FD3E), fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard(String title, int val, String unit, Function(int) onUpdate, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
              Text("$val $unit", style: GoogleFonts.poppins(color: color, fontWeight: FontWeight.w600)),
            ],
          ),
          Row(
            children: [
              IconButton(onPressed: () => onUpdate(val > 1 ? val - 1 : 1), icon: const Icon(Icons.remove_circle_outline)),
              IconButton(onPressed: () => onUpdate(val + 1), icon: const Icon(Icons.add_circle_outline)),
            ],
          )
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: ACTIVE TIMER (ANIMATED)
// ---------------------------------------------------------------------------

class ActiveTimerScreen extends StatefulWidget {
  final int work;
  final int rest;
  final int rounds;
  const ActiveTimerScreen({super.key, required this.work, required this.rest, required this.rounds});

  @override
  State<ActiveTimerScreen> createState() => _ActiveTimerScreenState();
}

class _ActiveTimerScreenState extends State<ActiveTimerScreen> {
  TimerPhase currentPhase = TimerPhase.work;
  int currentRound = 1;

  @override
  Widget build(BuildContext context) {
    bool isWork = currentPhase == TimerPhase.work;
    Color phaseColor = isWork ? const Color(0xFFD0FD3E) : Colors.blueAccent;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white)),
                  Text("ROUND $currentRound / ${widget.rounds}", style: GoogleFonts.poppins(color: Colors.white70, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 48),
                ],
              ),
              const Spacer(),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 280,
                    height: 280,
                    child: CircularProgressIndicator(
                      value: 0.7,
                      strokeWidth: 12,
                      color: phaseColor,
                      backgroundColor: Colors.white10,
                      strokeCap: StrokeCap.round,
                    ),
                  ).animate(onPlay: (c) => c.repeat()).rotate(duration: 5.seconds),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(isWork ? "${widget.work}" : "${widget.rest}", style: GoogleFonts.poppins(fontSize: 80, color: Colors.white, fontWeight: FontWeight.w900)),
                      Text(isWork ? "WORK" : "REST", style: GoogleFonts.poppins(fontSize: 20, color: phaseColor, fontWeight: FontWeight.bold, letterSpacing: 4)),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TimerSummaryScreen())),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(30)),
                  child: Text("FINISH SESSION", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: TIMER SUMMARY
// ---------------------------------------------------------------------------

class TimerSummaryScreen extends StatelessWidget {
  const TimerSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(FontAwesomeIcons.circleCheck, color: Color(0xFFD0FD3E), size: 100).animate().scale(duration: 600.ms),
            const SizedBox(height: 32),
            Text("Session Complete!", style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text("You successfully completed 8 rounds of HIIT", textAlign: TextAlign.center, style: GoogleFonts.poppins(color: Colors.grey)),
            const SizedBox(height: 48),
            Row(
              children: [
                _buildSummaryStat("Time", "12:40", Colors.blue),
                _buildSummaryStat("Avg BPM", "142", Colors.redAccent),
              ],
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 60),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: Text("Return to Dashboard", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryStat(String label, String val, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(24)),
        child: Column(
          children: [
            Text(val, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
            Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: WORKOUT COMPLETE SUMMARY (Generic)
// ---------------------------------------------------------------------------

class WorkoutCompleteSummary extends StatelessWidget {
  const WorkoutCompleteSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFFD0FD3E),
                child: Icon(Icons.check, size: 50, color: Colors.black),
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
            const SizedBox(height: 32),
            Text("Great Job!", style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold)),
            Text("Workout session saved to your diary.", textAlign: TextAlign.center, style: GoogleFonts.poppins(color: Colors.grey)),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: Text("Back to Dashboard", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}