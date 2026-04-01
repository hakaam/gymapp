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

const Color kPrimaryTeal = Color(0xFF00DDB3);
const Color kBgColor = Color(0xFFF8F9FA);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kPurpleAccent = Colors.purpleAccent;
const Color kPinkAccent = Colors.pinkAccent;
const Color kOrangeAccent = Colors.orangeAccent;

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum ActivityStatus { active, pending, completed }
enum RunIntensity { easy, moderate, hard }

// ---------------------------------------------------------------------------
// SCREEN 1: RUNNING DASHBOARD
// ---------------------------------------------------------------------------

class RunningDashboard extends StatefulWidget {
  const RunningDashboard({super.key});

  @override
  State<RunningDashboard> createState() => _RunningDashboardState();
}

class _RunningDashboardState extends State<RunningDashboard> {
  double weeklyProgress = 0.7; // 70% of weekly goal
  double totalDistance = 10.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: kCardWhite,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 5,
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: kTextBlack),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.5),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Running",
              style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const Icon(Icons.keyboard_arrow_down, color: kTextBlack),
          ],
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: kCardWhite,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.settings_outlined, color: kTextBlack),
                onPressed: () {},
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.5),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 2),
            _buildDistanceRing(),
            const SizedBox(height: 3),
            _buildStatsRow(),
            const SizedBox(height: 3),
            _buildWeeklyChartCard(),
            const SizedBox(height: 20),
            _buildSectionHeader("Friends Activity", "View all"),
            const SizedBox(height: 12),
            _buildChallengeCard(),
            _buildFriendActivityCard(
              "Sarah Chen",
              "Just finished 5k run",
              "25 min ago",
              "https://randomuser.me/api/portraits/women/44.jpg",
              ActivityStatus.completed,
            ),
            _buildFriendActivityCard(
              "Mike Ross",
              "Running now • 3.2 km",
              "Live",
              "https://randomuser.me/api/portraits/men/32.jpg",
              ActivityStatus.active,
            ),
            const SizedBox(height: 20),
            _buildNavigationButtons(context),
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
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good morning, Alex!",
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
                Text(
                  "Ready for your run?",
                  style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                ),
                const SizedBox(width: 6),
                Text(
                  "Ready",
                  style: GoogleFonts.poppins(color: kPrimaryTeal, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildDistanceRing() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      width: 280,
      height: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.04)),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 220,
            height: 220,
            child: PieChart(
              PieChartData(
                startDegreeOffset: 140,
                sectionsSpace: 0,
                centerSpaceRadius: 100,
                sections: [
                  PieChartSectionData(
                    value: 70,
                    color: kPrimaryTeal,
                    radius: 12,
                    showTitle: false,
                  ),
                  PieChartSectionData(
                    value: 30,
                    color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                    radius: 12,
                    showTitle: false,
                  ),
                ],
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                totalDistance.toStringAsFixed(1),
                style: GoogleFonts.poppins(fontSize: 48, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
              Text(
                "Distance (km)",
                style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Weekly goal: 15 km",
                  style: GoogleFonts.poppins(fontSize: 11, color: kPrimaryTeal, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack);
  }

  Widget _buildStatsRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildSimpleStat(Icons.favorite, "110", "Heart rate", kPinkAccent),
          _buildSimpleStat(Icons.access_time_filled, "22:15", "Time track", kPurpleAccent),
          _buildSimpleStat(Icons.local_fire_department, "350", "Calories", kOrangeAccent),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2);
  }

  Widget _buildSimpleStat(IconData icon, String val, String label, Color color) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 4),
            Text(
                val,
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: kTextBlack)
            ),
          ],
        ),
        Text(
            label,
            style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey)
        ),
      ],
    );
  }

  Widget _buildWeeklyChartCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.02)),
            blurRadius: 15,
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Activity Weekly",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: kTextBlack),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.keyboard_arrow_down, color: kPrimaryTeal, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (val, meta) {
                        const days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
                        int index = val.toInt();
                        if (index >= 0 && index < days.length) {
                          return Text(
                              days[index],
                              style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)
                          );
                        }
                        return const Text("");
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 2), FlSpot(1, 4), FlSpot(2, 3), FlSpot(3, 5),
                      FlSpot(4, 7), FlSpot(5, 4), FlSpot(6, 6),
                    ],
                    isCurved: true,
                    gradient: const LinearGradient(
                      colors: [kPrimaryTeal, Colors.purpleAccent],
                    ),
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, p, bar, i) => FlDotCirclePainter(
                        radius: spot.x == 4 ? 6 : 4,
                        color: kCardWhite,
                        strokeWidth: 2,
                        strokeColor: Colors.purpleAccent,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors: [
                          kPrimaryTeal.withAlpha(_alphaFromOpacity(0.2)),
                          Colors.purpleAccent.withAlpha(_alphaFromOpacity(0.1)),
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
    ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.1);
  }

  Widget _buildSectionHeader(String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: kTextBlack),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              action,
              style: GoogleFonts.poppins(color: kPrimaryTeal, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms);
  }

  Widget _buildChallengeCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RunningMap()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.02)),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.emoji_events, color: kPrimaryTeal, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Weekend Challenge",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15, color: kTextBlack),
                  ),
                  Text(
                    "Join 3 friends • 10 km run",
                    style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward, color: kPrimaryTeal, size: 18),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.3);
  }

  Widget _buildFriendActivityCard(String name, String activity, String time, String imageUrl, ActivityStatus status) {
    Color statusColor = status == ActivityStatus.active
        ? Colors.green
        : status == ActivityStatus.completed
        ? kPrimaryTeal
        : kTextGrey;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14, color: kTextBlack),
                ),
                Text(
                  activity,
                  style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              time,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: statusColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 800.ms).slideX();
  }

  Widget _buildNavigationButtons(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RunningMap()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryTeal,
                foregroundColor: kTextBlack,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Start Run",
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
                  MaterialPageRoute(builder: (context) => const RunHistoryScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kPrimaryTeal,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: kPrimaryTeal, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "History",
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
// SCREEN 2: RUNNING MAP TRACKING
// ---------------------------------------------------------------------------

class RunningMap extends StatefulWidget {
  const RunningMap({super.key});

  @override
  State<RunningMap> createState() => _RunningMapState();
}

class _RunningMapState extends State<RunningMap> {
  double currentDistance = 3.2;
  int currentDuration = 1850; // in seconds
  bool isRunning = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: Stack(
        children: [
          // Map Background
          Container(
            color: const Color(0xFFE3E5E8),
            child: Center(
              child: Opacity(
                opacity: 0.9,
                child: Image.network(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSbymDwtD8ItX8niCDWmXyF3_kyPeCXEpr1kA&s",
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
            ),
          ).animate().fadeIn(duration: 800.ms),

          // Route Painter
          Positioned.fill(
            child: CustomPaint(
              painter: RoutePainter(kPrimaryTeal, currentDistance / 10),
            ),
          ).animate().shimmer(delay: 500.ms, duration: 1.seconds),

          // App Bar Buttons
          Positioned(
            top: 50,
            left: 16,
            child: _buildCircleBtn(Icons.chevron_left, () => Navigator.pop(context)),
          ).animate().fadeIn().slideX(begin: -1),
          Positioned(
            top: 50,
            right: 16,
            child: _buildCircleBtn(Icons.refresh, () {
              setState(() {
                currentDistance = 0;
                currentDuration = 0;
              });
            }),
          ).animate().fadeIn().slideX(begin: 1),

          // Live Stats Overlay
          Positioned(
            top: 120,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: kCardWhite,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.1)),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ).animate(onPlay: (c) => c.repeat()).fadeIn(duration: 1.seconds),
                  const SizedBox(width: 8),
                  Text(
                    "LIVE",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.red,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatDuration(currentDuration),
                    style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 300.ms),

          // Bottom Tracking Card
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(14),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kCardWhite,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.1)),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundImage: NetworkImage("https://randomuser.me/api/portraits/women/44.jpg"),
                      ).animate().scale(delay: 200.ms),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Helen Parker",
                              style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: kTextBlack),
                            ),
                            Text(
                              "Running together",
                              style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                            ),
                          ],
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: currentDistance.toStringAsFixed(1),
                              style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: kTextBlack),
                            ),
                            TextSpan(
                              text: " km",
                              style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Pace Slider
                  Row(
                    children: [
                      Text(
                        "Slow",
                        style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                      ),
                      Expanded(
                        child: Slider(
                          value: 5.0,
                          min: 3.0,
                          max: 7.0,
                          divisions: 8,
                          activeColor: kPrimaryTeal,
                          inactiveColor: kTextGrey.withAlpha(_alphaFromOpacity(0.2)),
                          onChanged: (value) {},
                        ),
                      ),
                      Text(
                        "Fast",
                        style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 20),

                  // Split Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildSplitStat("Avg Pace", "5'20\""),
                      _buildSplitStat("Current", "4'55\""),
                      _buildSplitStat("Elevation", "124m"),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Control Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionBtn(FontAwesomeIcons.route),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isRunning = !isRunning;
                          });
                        },
                        child: Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: kPrimaryTeal,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.4)),
                                blurRadius: 15,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Icon(
                            isRunning ? Icons.pause : Icons.play_arrow,
                            color: kCardWhite,
                            size: 36,
                          ),
                        ).animate(
                          onPlay: (c) => isRunning ? c.repeat(reverse: true) : null,
                        ).scale(
                          begin: const Offset(1, 1),
                          end: const Offset(1.1, 1.1),
                          duration: 2.seconds,
                        ),
                      ),
                      _buildActionBtn(FontAwesomeIcons.chartBar),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ).animate().slideY(begin: 1, duration: 600.ms),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kCardWhite,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.1)),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(icon, color: kTextBlack, size: 20),
      ),
    );
  }

  Widget _buildActionBtn(IconData icon) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: kTextGrey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(child: FaIcon(icon, size: 18, color: kTextBlack)),
    );
  }

  Widget _buildSplitStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
        ),
      ],
    );
  }

  String _formatDuration(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int secs = seconds % 60;

    if (hours > 0) {
      return "$hours:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
    }
    return "${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: RUN HISTORY SCREEN
// ---------------------------------------------------------------------------

class RunHistoryScreen extends StatefulWidget {
  const RunHistoryScreen({super.key});

  @override
  State<RunHistoryScreen> createState() => _RunHistoryScreenState();
}

class _RunHistoryScreenState extends State<RunHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Run History",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: kTextBlack),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildStatsOverview(),
            const SizedBox(height: 24),
            _buildMonthSelector(),
            const SizedBox(height: 20),
            _buildHistoryList(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsOverview() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kPrimaryTeal, kPrimaryTeal.withAlpha(_alphaFromOpacity(0.7))],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _overviewStat("Total Runs", "48", "km"),
          _overviewStat("Total Time", "32.5", "h"),
          _overviewStat("Avg Pace", "5'20", "/km"),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).scale();
  }

  Widget _overviewStat(String label, String value, String unit) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 12),
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              value,
              style: GoogleFonts.poppins(color: kCardWhite, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 2),
            Text(
              unit,
              style: GoogleFonts.poppins(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMonthSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _monthTab("June", true),
          _monthTab("July", false),
          _monthTab("August", false),
        ],
      ),
    );
  }

  Widget _monthTab(String month, bool isSelected) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryTeal : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          month,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: isSelected ? kCardWhite : kTextBlack,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryList() {
    final List<Map<String, dynamic>> runs = [
      {"date": "Today", "distance": "5.2", "time": "28:15", "pace": "5'26", "calories": "320"},
      {"date": "Yesterday", "distance": "8.5", "time": "47:30", "pace": "5'35", "calories": "510"},
      {"date": "Aug 15", "distance": "6.8", "time": "38:45", "pace": "5'42", "calories": "410"},
      {"date": "Aug 12", "distance": "10.2", "time": "58:20", "pace": "5'43", "calories": "620"},
      {"date": "Aug 8", "distance": "7.5", "time": "41:10", "pace": "5'29", "calories": "450"},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: runs.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCardWhite,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    runs[index]["date"],
                    style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: kPrimaryTeal),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${runs[index]["calories"]} kcal",
                      style: GoogleFonts.poppins(fontSize: 10, color: kPrimaryTeal),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _historyStat("Distance", "${runs[index]["distance"]} km"),
                  _historyStat("Time", runs[index]["time"]),
                  _historyStat("Pace", runs[index]["pace"]),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(delay: (200 + index * 100).ms).slideX();
      },
    );
  }

  Widget _historyStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// CUSTOM PAINTER FOR ROUTE
// ---------------------------------------------------------------------------

class RoutePainter extends CustomPainter {
  final Color color;
  final double progress;

  RoutePainter(this.color, this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.8, size.height * 0.1)
      ..lineTo(size.width * 0.7, size.height * 0.25)
      ..lineTo(size.width * 0.75, size.height * 0.35)
      ..lineTo(size.width * 0.6, size.height * 0.45)
      ..lineTo(size.width * 0.5, size.height * 0.5);

    // Draw the main path
    canvas.drawPath(path, paint);

    // Draw progress dots
    final dotPaint = Paint()..color = color;
    final outerDotPaint = Paint()
      ..color = color.withAlpha(_alphaFromOpacity(0.3));

    // Endpoint dot
    double dotRadius = 15 * (0.5 + progress * 0.5);
    canvas.drawCircle(
        Offset(size.width * 0.5, size.height * 0.5),
        dotRadius.toDouble(),
        outerDotPaint
    );
    canvas.drawCircle(
        Offset(size.width * 0.5, size.height * 0.5),
        6.0,
        dotPaint
    );

    // Start point dot
    canvas.drawCircle(
        Offset(size.width * 0.8, size.height * 0.1),
        4.0,
        dotPaint
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return oldDelegate is RoutePainter && oldDelegate.progress != progress;
  }
}