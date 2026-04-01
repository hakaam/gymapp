import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enums following the requested naming convention
enum ExerciseStatus { pending, completed, inProgress }

// ---------------------------------------------------------------------------
// SCREEN 1: FULL BODY WARM-UP
// ---------------------------------------------------------------------------

class FullBodyWarmUpScreen extends StatelessWidget {
  const FullBodyWarmUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color accentColor = Color(0xFFF07151);
    const Color _ = Colors.white;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('FullBodyWarmUp'),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ).animate().fadeIn().scale(),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                    blurRadius: 10,
                  )
                ],
              ),
              child: const Icon(Icons.settings_outlined, color: Colors.black, size: 20),
            ),
          ).animate().fadeIn(delay: 200.ms).scale(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image Section
            Container(
              margin: const EdgeInsets.all(8.0),
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                image: const DecorationImage(
                  image: NetworkImage('https://plus.unsplash.com/premium_photo-1663133555791-095209f6e63b?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Full Body Warm-Up",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ).animate().fadeIn(delay: 300.ms).slideX(),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      _buildInfoChip(FontAwesomeIcons.clock, "10 min", accentColor),
                      const SizedBox(width: 12),
                      _buildInfoChip(FontAwesomeIcons.fire, "10 min", accentColor),
                    ],
                  ).animate().fadeIn(delay: 400.ms),
                  const SizedBox(height: 5),
                  Text(
                    "Set 1",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ).animate().fadeIn(delay: 500.ms),
                  const SizedBox(height: 5),

                  // Exercise List
                  _buildExerciseCard(
                    "Arm Circles",
                    "15 min",
                    1.0,
                    "https://plus.unsplash.com/premium_photo-1663036285669-b4de0dc8e41e?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    0,
                    context,
                  ),
                  _buildExerciseCard(
                    "Hip Circles",
                    "10 min",
                    0.5,
                    "https://plus.unsplash.com/premium_photo-1663090429784-50fe3a9aa1c6?q=80&w=1469&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    1,
                    context,
                  ),
                  _buildExerciseCard(
                    "Knee Circles",
                    "05 min",
                    0.0,
                    "https://plus.unsplash.com/premium_photo-1664298832416-3016045d2fd7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    2,
                    context,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: accentColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 0,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HeartRateScreen()),
              );
            },
            child: Text(
              "Start",
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
        ),
      ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.5, end: 0),
    );
  }

  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Row(
      children: [
        FaIcon(icon, size: 14, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildExerciseCard(String title, String time, double progress, String img, int index, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ExerciseDetailScreen(exerciseName: title)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.02)),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(img, width: 60, height: 60, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                      const Icon(Icons.arrow_forward, size: 16, color: Colors.grey),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(time, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                      const Spacer(),
                      Text("${(progress * 100).toInt()}%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                    color: const Color(0xFFF07151),
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (600 + (index * 100)).ms).slideX(begin: 0.1, end: 0);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: HEART RATE MEASUREMENT
// ---------------------------------------------------------------------------

class HeartRateScreen extends StatelessWidget {
  const HeartRateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color accentColor = Color(0xFFF07151);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn().scale(),
        title: Text(
          "Heart rate",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 5),
          // Ring Gauge using fl_chart
          SizedBox(
            height: 200,
            width: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 70,
                    startDegreeOffset: 180,
                    sections: [
                      PieChartSectionData(
                        color: accentColor,
                        value: 65,
                        radius: 12,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                        value: 35,
                        radius: 12,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        color: Colors.transparent,
                        value: 100,
                        radius: 12,
                        showTitle: false,
                      ),
                    ],
                  ),
                ).animate().rotate(duration: 1.seconds, curve: Curves.easeInOut),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FaIcon(FontAwesomeIcons.solidHeart, color: accentColor, size: 30)
                        .animate(onPlay: (controller) => controller.repeat(reverse: true))
                        .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.1, 1.1)),
                    const SizedBox(height: 8),
                    Text(
                      "65%",
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(delay: 400.ms).scale(),

          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "60",
                style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              Text(
                "bpm",
                style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(width: 15),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  "Normal",
                  style: GoogleFonts.poppins(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ).animate().fadeIn(delay: 500.ms),

          const SizedBox(height: 6),
          Text(
            "Keep your finger on the camera\nuntil the measurement is\ncomplete.",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(color: Colors.grey[600], height: 1.5),
          ).animate().fadeIn(delay: 600.ms),

          const Spacer(),
          // EKG Wave Line Chart
          SizedBox(
            height: 150,
            width: double.infinity,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: _generateEKGSpots(),
                    isCurved: true,
                    color: accentColor,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [accentColor.withAlpha(_alphaFromOpacity(0.2)), Colors.transparent],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2, end: 0),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CongratsScreen()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: accentColor),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text("Finish Measurement", style: GoogleFonts.poppins(color: accentColor, fontWeight: FontWeight.bold)),
              ),
            ),
          ).animate().fadeIn(delay: 900.ms),
        ],
      ),
    );
  }

  List<FlSpot> _generateEKGSpots() {
    List<FlSpot> spots = [];
    for (double i = 0; i < 20; i++) {
      double y = (i % 5 == 2) ? 4 : (i % 5 == 3) ? -2 : 0.5;
      spots.add(FlSpot(i, y + Random().nextDouble()));
    }
    return spots;
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: CONGRATS / FINISHED
// ---------------------------------------------------------------------------

class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color accentColor = Color(0xFFF07151);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundColor: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
              child: const Icon(Icons.share, color: Colors.black, size: 18),
            ),
          ).animate().scale(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Congrats Banner Placeholder
            Container(
              height: 140,
              width: double.infinity,
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(color: accentColor.withAlpha(_alphaFromOpacity(0.3)), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "CONGRATS",
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 2,
                      ),
                    ).animate().shimmer(duration: 2.seconds),
                    const Icon(FontAwesomeIcons.trophy, color: Colors.white, size: 30),
                  ],
                ),
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

            const SizedBox(height: 40),
            Text(
              "You've finished",
              style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey[600]),
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 8),
            Text(
              "Full Body Tone • 15-Min\nSculpt",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),

            const SizedBox(height: 40),
            // Stat Grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatBox(FontAwesomeIcons.fire, "120 kcal", "Calories", 0),
                _buildStatBox(FontAwesomeIcons.clock, "15 min", "Time", 1),
                _buildStatBox(FontAwesomeIcons.handFist, "12", "Moves", 2),
              ],
            ),

            const Spacer(),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WorkoutSummaryScreen()),
                      );
                    },
                    child: Text("Save & Continue", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.2),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const HeartRateScreen()),
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: Text("Measure Heart Rate", style: GoogleFonts.poppins(color: Colors.black87, fontWeight: FontWeight.w600)),
                  ),
                ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.2),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(IconData icon, String value, String label, int index) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          FaIcon(icon, color: const Color(0xFFF07151), size: 20),
          const SizedBox(height: 12),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
        ],
      ),
    ).animate().fadeIn(delay: (500 + (index * 100)).ms).scale();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: EXERCISE DETAIL SCREEN
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatelessWidget {
  final String exerciseName;

  const ExerciseDetailScreen({super.key, required this.exerciseName});

  @override
  Widget build(BuildContext context) {
    const Color accentColor = Color(0xFFF07151);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          exerciseName,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: accentColor.withAlpha(_alphaFromOpacity(0.1)),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?auto=format&fit=crop&q=80&w=800'),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn(duration: 600.ms),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Exercise Details",
                        style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: accentColor.withAlpha(_alphaFromOpacity(0.1)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "Beginner",
                          style: GoogleFonts.poppins(color: accentColor, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 20),

                  _buildInfoRow("Sets", "3 sets", 0),
                  _buildInfoRow("Reps", "12-15 reps", 1),
                  _buildInfoRow("Rest", "60 seconds", 2),
                  _buildInfoRow("Calories", "45 kcal", 3),

                  const SizedBox(height: 30),

                  Text(
                    "Instructions",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                  ).animate().fadeIn(delay: 800.ms),

                  const SizedBox(height: 12),

                  Text(
                    "1. Stand with feet shoulder-width apart\n"
                        "2. Extend arms straight out to sides\n"
                        "3. Make small circles forward for 30 seconds\n"
                        "4. Reverse direction for 30 seconds\n"
                        "5. Repeat for desired duration",
                    style: GoogleFonts.poppins(fontSize: 14, height: 1.8, color: Colors.grey[700]),
                  ).animate().fadeIn(delay: 900.ms).slideX(),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const HeartRateScreen()),
                        );
                      },
                      child: Text(
                        "Start Exercise",
                        style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(color: Colors.grey[600])),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        ],
      ),
    ).animate().fadeIn(delay: (500 + (index * 100)).ms).slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: WORKOUT SUMMARY SCREEN
// ---------------------------------------------------------------------------

class WorkoutSummaryScreen extends StatelessWidget {
  const WorkoutSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color accentColor = Color(0xFFF07151);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Workout Summary",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [accentColor, accentColor.withAlpha(_alphaFromOpacity(0.8))],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withAlpha(_alphaFromOpacity(0.3)),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total Time",
                              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
                            ),
                            Text(
                              "15:30",
                              style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Calories",
                              style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
                            ),
                            Text(
                              "185 kcal",
                              style: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildSummaryStat("Avg HR", "142 bpm"),
                        _buildSummaryStat("Max HR", "168 bpm"),
                        _buildSummaryStat("Recovery", "2 min"),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).scale(),

              const SizedBox(height: 30),

              Text(
                "Exercise Breakdown",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 16),

              _buildBreakdownItem("Arm Circles", "3 sets • 15 reps", "45 kcal", 0),
              _buildBreakdownItem("Hip Circles", "3 sets • 12 reps", "35 kcal", 1),
              _buildBreakdownItem("Knee Circles", "2 sets • 10 reps", "25 kcal", 2),
              _buildBreakdownItem("Jumping Jacks", "3 sets • 20 reps", "80 kcal", 3),

              const SizedBox(height: 30),

              Text(
                "Achievements",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 800.ms),

              const SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildAchievementBadge(FontAwesomeIcons.bolt, "Speed\nDemon", 0),
                    _buildAchievementBadge(FontAwesomeIcons.heart, "Heart\nMaster", 1),
                    _buildAchievementBadge(FontAwesomeIcons.trophy, "First\nWorkout", 2),
                    _buildAchievementBadge(FontAwesomeIcons.fire, "Calorie\nBurner", 3),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: accentColor),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        "Home",
                        style: GoogleFonts.poppins(color: accentColor, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const FullBodyWarmUpScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        "New Workout",
                        style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 1200.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildBreakdownItem(String exercise, String details, String calories, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exercise, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                Text(details, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Text(calories, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: const Color(0xFFF07151))),
        ],
      ),
    ).animate().fadeIn(delay: (500 + (index * 100)).ms).slideX(begin: 0.1);
  }

  Widget _buildAchievementBadge(IconData icon, String label, int index) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF07151).withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: FaIcon(icon, color: const Color(0xFFF07151), size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (900 + (index * 100)).ms).scale();
  }
}

// ---------------------------------------------------------------------------
// NAVIGATION DEMO SCREEN (Entry Point)
// ---------------------------------------------------------------------------

class WorkoutNavigationDemo extends StatelessWidget {
  const WorkoutNavigationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Workout App",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF07151),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to Workout App",
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn().slideY(),
            const SizedBox(height: 40),
            _buildNavButton(
              context,
              "Start Full Body Warm-Up",
              const FullBodyWarmUpScreen(),
              0,
            ),
            const SizedBox(height: 16),
            _buildNavButton(
              context,
              "Measure Heart Rate",
              const HeartRateScreen(),
              1,
            ),
            const SizedBox(height: 16),
            _buildNavButton(
              context,
              "View Congrats Screen",
              const CongratsScreen(),
              2,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String label, Widget screen, int index) {
    return SizedBox(
      width: 250,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF07151),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
    ).animate().fadeIn(delay: (300 + (index * 100)).ms).slideY(begin: 0.2);
  }
}