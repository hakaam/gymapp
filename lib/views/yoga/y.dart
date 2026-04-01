import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math' as math;

// Enums following naming conventions (lowercase properties)
enum YogaLevel { beginner, intermediate, advanced }

enum SessionStatus { pending, active, completed }

// ---------------------------------------------------------------------------
// SCREEN 1: YOGA & MEDITATION DASHBOARD (ROOT)
// ---------------------------------------------------------------------------

class YogaDashboardScreen extends StatelessWidget {
  const YogaDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color neonLime = Color(0xFFD0FD3E);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).pop(), // Fully working back button on first screen
        ).animate().fadeIn().slideX(begin: -0.5),
        title: Text(
          "Yoga & Calm",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const YogaProgressScreen())),
            icon: const Icon(Icons.insights_outlined),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8), // Uniform screen-level padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Start Your Journey",
              style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
            ).animate().fadeIn().slideX(begin: -0.2),
            const SizedBox(height: 6),

            // Daily Recommendation Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AsanaGuidanceScreen())),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundColor: neonLime,
                      child: Icon(FontAwesomeIcons.sun, color: Colors.black),
                    ).animate().scale(duration: 600.ms),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Surya Namaskar", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                          Text("12 Steps • 15 Mins", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),

            const SizedBox(height: 1),
            _SectionHeader(title: "Popular Asanas", onAction: () {}),

            // Horizontal Grid-like Scroll
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _YogaSquareCard(title: "Tree Pose", level: "Beginner", icon: FontAwesomeIcons.tree, color: Colors.green.shade50),
                  _YogaSquareCard(title: "Lotus Pose", level: "Intermediate", icon: FontAwesomeIcons.spa, color: Colors.pink.shade50),
                  _YogaSquareCard(title: "Cobra Pose", level: "Advanced", icon: FontAwesomeIcons.snapchat, color: Colors.orange.shade50),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 1),
            _SectionHeader(title: "Guided Meditation", onAction: () {}),

            _MeditationTile(
              title: "Deep Sleep Ritual",
              time: "20 min",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MindfulnessPlayerScreen())),
            ),
            _MeditationTile(
              title: "Anxiety Relief",
              time: "10 min",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MindfulnessPlayerScreen())),
            ),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const BookTrainerScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Find a Yoga Guru"),
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: ASANA GUIDANCE (DETAIL)
// ---------------------------------------------------------------------------

class AsanaGuidanceScreen extends StatelessWidget {
  const AsanaGuidanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Padahastasana", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=800",
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text("Standing Forward Bend", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text("Improves digestion and stretches hamstrings.", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 24),
            _StepItem(num: "01", text: "Inhale and lift your arms overhead."),
            _StepItem(num: "02", text: "Exhale and bend forward from the hips."),
            _StepItem(num: "03", text: "Keep your spine long as you touch your toes."),
            _StepItem(num: "04", text: "Hold the position for 5 deep breaths."),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const YogaProgressScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD0FD3E),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Perform Session Now", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: MINDFULNESS PLAYER
// ---------------------------------------------------------------------------

class MindfulnessPlayerScreen extends StatelessWidget {
  const MindfulnessPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Meditation", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const Spacer(),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 30)],
              ),
              child: Center(
                child: const Icon(FontAwesomeIcons.spa, size: 80, color: Color(0xFFD0FD3E)),
              ),
            ).animate().scale(duration: 800.ms, curve: Curves.elasticOut),
            const SizedBox(height: 40),
            Text("Inner Peace Ritual", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("by Dr. Calm", style: GoogleFonts.poppins(color: Colors.grey)),
            const Spacer(),

            // Waveform Mock
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(30, (index) {
                double h = math.Random().nextDouble() * 40 + 5;
                return Container(
                  width: 3,
                  height: h,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(color: index < 12 ? Colors.black : Colors.grey.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(2)),
                );
              }),
            ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2.seconds),

            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _PlayerBtn(icon: Icons.skip_previous, size: 40),
                const SizedBox(width: 30),
                _PlayerBtn(icon: Icons.play_arrow, size: 70, color: const Color(0xFFD0FD3E)),
                const SizedBox(width: 30),
                _PlayerBtn(icon: Icons.skip_next, size: 40),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: PROGRESS TRACKING (STATISTICS)
// ---------------------------------------------------------------------------

class YogaProgressScreen extends StatelessWidget {
  const YogaProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weekly Insights", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  Text("Training Volume", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _makeGroupData(0, 10),
                          _makeGroupData(1, 15),
                          _makeGroupData(2, 8),
                          _makeGroupData(3, 12),
                          _makeGroupData(4, 5),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 24),
            Text("Activity History", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _HistoryTile(title: "Morning Sun Salutation", xp: "+120 XP", icon: Icons.wb_sunny_outlined),
            _HistoryTile(title: "Anxiety Relief Session", xp: "+80 XP", icon: Icons.favorite_outline),
            _HistoryTile(title: "Deep Sleep Ritual", xp: "+100 XP", icon: Icons.nightlight_outlined),

            const SizedBox(height: 32),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  const Icon(Icons.stars, color: Color(0xFFD0FD3E)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text("You have completed 4 sessions this week. Keep it up!", style: GoogleFonts.poppins(color: Colors.white, fontSize: 13)),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, color: const Color(0xFFD0FD3E), width: 16, borderRadius: BorderRadius.circular(4))
    ]);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: BOOK TRAINER (APPOINTMENT)
// ---------------------------------------------------------------------------

class BookTrainerScreen extends StatelessWidget {
  const BookTrainerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Yoga Gurus", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: 4,
        itemBuilder: (context, index) {
          final names = ["Coach Sarah", "Guru Marcus", "Elena Yoga", "Master Zen"];
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
            ),
            child: ListTile(
              onTap: () {},
              leading: const CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
              ),
              title: Text(names[index], style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              subtitle: const Text("10+ yrs Exp • Vinyasa Expert"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
            ),
          ).animate().fadeIn(delay: (index * 100).ms).slideX();
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// REUSABLE UI COMPONENTS
// ---------------------------------------------------------------------------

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
          TextButton(onPressed: onAction, child: const Text("See All")),
        ],
      ),
    );
  }
}

class _YogaSquareCard extends StatelessWidget {
  final String title;
  final String level;
  final IconData icon;
  final Color color;

  const _YogaSquareCard({required this.title, required this.level, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30),
          const Spacer(),
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(level, style: GoogleFonts.poppins(fontSize: 10, color: Colors.black54)),
        ],
      ),
    );
  }
}

class _MeditationTile extends StatelessWidget {
  final String title;
  final String time;
  final VoidCallback onTap;

  const _MeditationTile({required this.title, required this.time, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(backgroundColor: const Color(0xFFD0FD3E).withValues(alpha: 0.1), child:  Icon(Icons.baby_changing_station, color: Colors.black)),
        title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(time, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.play_circle_fill, color: Colors.black),
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final String num;
  final String text;

  const _StepItem({required this.num, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(num, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFD0FD3E))),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87))),
        ],
      ),
    );
  }
}

class _PlayerBtn extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color? color;

  const _PlayerBtn({required this.icon, required this.size, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color?.withValues(alpha: 0.2) ?? Colors.transparent, shape: BoxShape.circle),
      child: Icon(icon, size: size, color: Colors.black),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final String title;
  final String xp;
  final IconData icon;

  const _HistoryTile({required this.title, required this.xp, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500))),
          Text(xp, style: GoogleFonts.poppins(color: Colors.green, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}