import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Enums following the requested naming convention (lowercase properties)
enum ReportStatus { pending, completed, processing }

enum ActivityIntensity { low, moderate, high }

// ---------------------------------------------------------------------------
// SCREEN 1: WORKOUT REPORT
// ---------------------------------------------------------------------------

class WorkoutReportScreen extends StatelessWidget {
  const WorkoutReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color neonLime = Color(0xFFD0FD3E);
    const Color kBlack = Color(0xFF1A1A1A);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.maybePop(context),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.5),
        title: Text(
          "Workout Report",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ExerciseHistoryScreen()),
            ),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14), // Uniform screen-level padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Session Summary",
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2),

            const SizedBox(height: 16),

            // 1. WORKOUT OVERVIEW CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: kBlack.withValues(alpha: 0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _StatMini(label: "Calories", value: "450", unit: "kcal", icon: FontAwesomeIcons.fire, color: Colors.orange),
                      _StatMini(label: "Time", value: "45:12", unit: "min", icon: FontAwesomeIcons.clock, color: Colors.blue),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 180,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            startDegreeOffset: 180,
                            sectionsSpace: 0,
                            centerSpaceRadius: 70,
                            sections: [
                              PieChartSectionData(color: neonLime, value: 80, radius: 12, showTitle: false),
                              PieChartSectionData(color: Colors.grey.withValues(alpha: 0.1), value: 20, radius: 12, showTitle: false),
                              PieChartSectionData(color: Colors.transparent, value: 100, radius: 12, showTitle: false),
                            ],
                          ),
                        ).animate().rotate(duration: 800.ms, curve: Curves.easeOut),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("80%", style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold)),
                            Text("Form Accuracy", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

            const SizedBox(height: 16),

            // 2. TUTORIAL CARD (Navigates to Analysis)
            InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PerformanceAnalysisScreen()),
              ),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kBlack,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: neonLime,
                      child: Icon(Icons.analytics_outlined, color: kBlack),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Detailed Analysis", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                          Text("Check your muscle activation", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 11)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
                  ],
                ),
              ),
            ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.2),

            const SizedBox(height: 16),

            Text("Pro Tips", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            _TipRow(text: "Maintain a neutral spine during squats.", index: 0),
            _TipRow(text: "Exhale on the concentric (upward) phase.", index: 1),
            _TipRow(text: "Control the weight; don't let gravity do it.", index: 2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: PERFORMANCE ANALYSIS (Data Rich)
// ---------------------------------------------------------------------------

class PerformanceAnalysisScreen extends StatelessWidget {
  const PerformanceAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text("Performance Analysis", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bar Chart Container
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Muscle Engagement", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _makeGroupData(0, 12, Colors.blue),
                          _makeGroupData(1, 15, Colors.purple),
                          _makeGroupData(2, 8, Colors.orange),
                          _makeGroupData(3, 18, Colors.green),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _Legend(label: "Legs", color: Colors.blue),
                      _Legend(label: "Back", color: Colors.purple),
                      _Legend(label: "Arms", color: Colors.orange),
                      _Legend(label: "Core", color: Colors.green),
                    ],
                  )
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 24),
            Text("Trainer's Feedback", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blue.withValues(alpha: 0.1)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Coach Alex", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text(
                          "Your core engagement was exceptional during the last set. Try to slow down the tempo on your bicep curls next time.",
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y, Color color) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, color: color, width: 20, borderRadius: BorderRadius.circular(4))
    ]);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: EXERCISE HISTORY
// ---------------------------------------------------------------------------

class ExerciseHistoryScreen extends StatelessWidget {
  const ExerciseHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text("Workout History", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
            ),
            child: ListTile(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PerformanceAnalysisScreen())),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const FaIcon(FontAwesomeIcons.calendarDay, size: 18, color: Colors.blueAccent),
              ),
              title: Text("Oct ${24 - index}, 2023", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text("Leg Day • 45 mins", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              trailing: const Icon(Icons.chevron_right, size: 18),
            ),
          ).animate().fadeIn(delay: (index * 50).ms).slideX(begin: 0.1);
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// REUSABLE COMPONENTS
// ---------------------------------------------------------------------------

class _StatMini extends StatelessWidget {
  final String label, value, unit;
  final IconData icon;
  final Color color;

  const _StatMini({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
          child: FaIcon(icon, size: 14, color: color),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(width: 2),
                Text(unit, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _TipRow extends StatelessWidget {
  final String text;
  final int index;

  const _TipRow({required this.text, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFFD0FD3E), size: 18),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: GoogleFonts.poppins(fontSize: 12))),
        ],
      ),
    ).animate().fadeIn(delay: (600 + index * 100).ms).slideY(begin: 0.2);
  }
}

class _Legend extends StatelessWidget {
  final String label;
  final Color color;

  const _Legend({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}