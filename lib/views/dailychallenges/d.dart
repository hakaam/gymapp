import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for opacity replacement

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY CHALLENGE (HOME)
// ---------------------------------------------------------------------------

class DailyChallengeScreen extends StatefulWidget {
  const DailyChallengeScreen({super.key});

  @override
  State<DailyChallengeScreen> createState() => DailyChallengeScreenState();
}

class DailyChallengeScreenState extends State<DailyChallengeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.5),
        centerTitle: true,
        title: Text(
          "Daily Challenge",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.history, color: Colors.black),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ActivityHistoryScreen()),
                  );
                },
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.5),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Today's Activity Header
              Text(
                "Today's Activity",
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2),

              Text(
                "24 February, 2026",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),

              const SizedBox(height: 8),

              // Activity Rows
              _buildActivityRow(
                icon: FontAwesomeIcons.star,
                value: "10 th",
                label: "Time in General",
                bgColor: const Color(0xFFD6E9B3),
                delay: 300,
              ),
              _buildDivider(350),
              _buildActivityRow(
                icon: Icons.access_time_filled,
                value: "28m 45s",
                label: "Today's routine",
                bgColor: const Color(0xFFC7E4F1),
                delay: 400,
              ),
              _buildDivider(450),
              _buildActivityRow(
                icon: FontAwesomeIcons.award,
                value: "10 min",
                label: "Points earned",
                bgColor: const Color(0xFFF1B39B),
                delay: 500,
              ),

              const SizedBox(height: 2),

              // Progress Card containing Gauges (Clickable to go to Reward Screen)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChallengeRewardScreen()),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 7),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildGaugeSection(
                        title: "Level Activity",
                        subtitle: "Your general goal achievements",
                        percentage: "38%",
                        progress: 38,
                        trend: "▲ 5%",
                        gaugeColor: const Color(0xFF4CA2C4),
                        delay: 600,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                        child: Divider(color: Colors.grey.withValues(alpha: 0.2)),
                      ).animate().fadeIn(delay: 650.ms),
                      _buildGaugeSection(
                        title: "Success endurance",
                        subtitle: "Your general endurance success",
                        percentage: "54%",
                        progress: 54,
                        trend: "▼ 5%",
                        gaugeColor: const Color(0xFFE45D5B),
                        delay: 700,
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 550.ms).slideY(begin: 0.1),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityRow({
    required IconData icon,
    required String value,
    required String label,
    required Color bgColor,
    required int delay,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 7),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                FaIcon(icon, size: 16, color: Colors.black87),
                const SizedBox(width: 12),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1);
  }

  Widget _buildDivider(int delay) {
    return Divider(height: 16, color: Colors.grey.withValues(alpha: 0.1)).animate().fadeIn(delay: delay.ms);
  }

  Widget _buildGaugeSection({
    required String title,
    required String subtitle,
    required String percentage,
    required double progress,
    required String trend,
    required Color gaugeColor,
    required int delay,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: gaugeColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Text(
                  percentage,
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // Gauge Implementation
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: 270,
                    sectionsSpace: 0,
                    centerSpaceRadius: 30,
                    sections: [
                      PieChartSectionData(
                        color: gaugeColor,
                        value: progress,
                        radius: 8,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        color: gaugeColor.withValues(alpha: 0.2),
                        value: 100 - progress,
                        radius: 8,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      trend,
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ).animate().scale(delay: (delay + 100).ms, duration: 600.ms, curve: Curves.easeOutBack),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: ACTIVITY HISTORY
// ---------------------------------------------------------------------------

class ActivityHistoryScreen extends StatelessWidget {
  const ActivityHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          "History",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Header Stats
            Row(
              children: [
                Expanded(child: _buildHeaderStat("Total", "32.5h", const Color(0xFFD6E9B3))),
                const SizedBox(width: 14),
                Expanded(child: _buildHeaderStat("Streak", "12 days", const Color(0xFFF1B39B))),
              ],
            ).animate().slideY(begin: -0.2),

            const SizedBox(height: 24),

            // List of history items
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              itemBuilder: (context, index) {
                return _buildHistoryCard(index);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderStat(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(int index) {
    final dates = ["Feb 23", "Feb 22", "Feb 21", "Feb 20", "Feb 19"];
    final calories = ["420 kcal", "380 kcal", "510 kcal", "300 kcal", "450 kcal"];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const FaIcon(FontAwesomeIcons.personRunning, size: 20, color: Colors.black87),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dates[index],
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "Running",
                    style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          Text(
            calories[index],
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.green),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (100 * index).ms).slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: CHALLENGE REWARD
// ---------------------------------------------------------------------------

class ChallengeRewardScreen extends StatelessWidget {
  const ChallengeRewardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.grey.withValues(alpha: 0.1),
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),

            // Trophy Animation
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(begin: const Offset(0.9, 0.9), end: const Offset(1.1, 1.1), duration: 1.seconds),
                const FaIcon(FontAwesomeIcons.trophy, size: 80, color: Color(0xFFFFD700))
                    .animate()
                    .shake(duration: 800.ms, hz: 4)
                    .scale(duration: 600.ms, curve: Curves.elasticOut),
              ],
            ),

            const SizedBox(height: 40),

            Text(
              "Challenge Completed!",
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn().slideY(begin: 0.2),

            const SizedBox(height: 12),

            Text(
              "You've successfully reached your endurance goal for today. Keep up the great work!",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 32),

            // Stats Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStat("Points", "+50"),
                  Container(width: 1, height: 40, color: Colors.grey.withValues(alpha: 0.3)),
                  _buildStat("Rank", "#42"),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

            const Spacer(),

            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 20),
              height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  "Claim Reward",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ).animate().slideY(begin: 1.0, delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
      ],
    );
  }}
