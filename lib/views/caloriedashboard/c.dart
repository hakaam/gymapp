import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// CONSTANTS & THEME
// ---------------------------------------------------------------------------

const Color kLimeGreen = Color(0xFFC7F254);
const Color kGreenAccent = Color(0xFF8FD14F);
const Color kBlueAccent = Color(0xFF4B7BFF);
const Color kGreyBar = Color(0xFFE0E0E0);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);

// Helper to calculate Alpha from Opacity (0.0 - 1.0) -> (0 - 255)
int _alphaFromOpacity(double opacity) {
  return (opacity * 255).round();
}

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum StatType { fat, protein, carbs, macro }
enum Period { daily, weekly, monthly }

// ---------------------------------------------------------------------------
// SCREEN 1: CALORIE DASHBOARD
// ---------------------------------------------------------------------------

class CalorieDashboardScreen extends StatefulWidget {
  const CalorieDashboardScreen({super.key});

  @override
  CalorieDashboardScreenState createState() => CalorieDashboardScreenState();
}

class CalorieDashboardScreenState extends State<CalorieDashboardScreen> {
  int selectedTimeRange = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 2),
              _buildMainStats(),
              const SizedBox(height: 2),
              _buildNutrientRow(),
              const SizedBox(height: 4),
              _buildChartCard(),
              const SizedBox(height: 3),
              _buildNavigationButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleButton(
              icon: Icons.arrow_back_ios_new,
              onTap: () => Navigator.pop(context)
          ),
          Text(
            "Calorie",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: kTextBlack,
            ),
          ),
          CircleButton(icon: Icons.settings, onTap: () {}),
        ],
      ),
    ).animate().fade().slideY(begin: -0.2);
  }

  Widget _buildMainStats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FaIcon(FontAwesomeIcons.fire, color: kGreenAccent, size: 28)
                  .animate(onPlay: (c) => c.repeat())
                  .shimmer(duration: 2.seconds, color: kLimeGreen),
              const SizedBox(width: 8),
              Text(
                "372",
                style: GoogleFonts.poppins(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: kTextBlack,
                  height: 1.0,
                ),
              ),
              Text(
                "kcal",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: kTextGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "Burn 350 calorie left.",
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: kTextGrey,
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 200.ms).scale();
  }

  Widget _buildNutrientRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        children: [
          Expanded(
            child: NutrientCard(
                title: "Carbs",
                current: "281",
                total: "359g",
                percent: 0.78,
                color: kLimeGreen
            ),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: NutrientCard(
                title: "Protein",
                current: "20",
                total: "182g",
                percent: 0.15,
                color: kGreenAccent
            ),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: NutrientCard(
                title: "Fat",
                current: "120",
                total: "219g",
                percent: 0.55,
                color: kLimeGreen
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildChartCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CalorieStatsScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        height: 320,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "372kcal",
                    style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: kTextBlack
                    ),
                  ),
                  Text(
                    "Today",
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: kGreenAccent,
                        fontWeight: FontWeight.w600
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(child: LineChart(_mainChartData())),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ["1D", "1W", "1M", "3M", "6M", "All"]
                  .asMap()
                  .entries
                  .map((e) => _buildTimeSelector(e.key, e.value))
                  .toList(),
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 600.ms).slideY(begin: 0.1);
  }

  Widget _buildNavigationButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CalorieStatsScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kGreenAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "View Stats",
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
                  MaterialPageRoute(builder: (context) => const CalorieComparisonScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kGreenAccent,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: kGreenAccent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Compare",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 800.ms, duration: 400.ms);
  }

  Widget _buildTimeSelector(int index, String text) {
    final isSelected = selectedTimeRange == index;
    return GestureDetector(
      onTap: () => setState(() => selectedTimeRange = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: isSelected ? kLimeGreen : kTextGrey,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    ).animate().fade().scale();
  }

  LineChartData _mainChartData() {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0, maxX: 11, minY: 0, maxY: 6,
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 3),
            FlSpot(2.6, 2),
            FlSpot(4.9, 5),
            FlSpot(6.8, 3.1),
            FlSpot(8, 4),
            FlSpot(9.5, 3),
            FlSpot(11, 4)
          ],
          isCurved: true,
          color: kGreenAccent,
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, barData, index) {
              if (index == 2 || index == 6) {
                return FlDotCirclePainter(
                    radius: 6,
                    color: kLimeGreen,
                    strokeWidth: 2,
                    strokeColor: kCardWhite
                );
              }
              return FlDotCirclePainter(radius: 0, color: Colors.transparent);
            },
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                kGreenAccent.withAlpha(_alphaFromOpacity(0.3)),
                kGreenAccent.withAlpha(_alphaFromOpacity(0.0))
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
      lineTouchData: LineTouchData(
        touchTooltipData: LineTouchTooltipData(
          getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
            return touchedBarSpots.map((barSpot) {
              return LineTooltipItem(
                '${(barSpot.y * 300).toInt()} kcal',
                GoogleFonts.poppins(color: kLimeGreen, fontWeight: FontWeight.bold),
              );
            }).toList();
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: CALORIE STATS SCREEN
// ---------------------------------------------------------------------------

class CalorieStatsScreen extends StatefulWidget {
  const CalorieStatsScreen({super.key});

  @override
  CalorieStatsScreenState createState() => CalorieStatsScreenState();
}

class CalorieStatsScreenState extends State<CalorieStatsScreen> {
  double dragPosition = 0.0;
  final double dragWidth = 300.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 10),
              _buildBarChartCard(),
              const SizedBox(height: 1),
              _buildStatsList(),
              const SizedBox(height: 30),
              _buildRecalibrateSlider(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleButton(
              icon: Icons.arrow_back_ios_new,
              onTap: () => Navigator.pop(context)
          ),
          Text(
            "Calorie Stats",
            style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: kTextBlack
            ),
          ),
          CircleButton(
              icon: Icons.share,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Stats shared!")),
                );
              }
          ),
        ],
      ),
    ).animate().fade().slideY(begin: -0.2);
  }

  Widget _buildBarChartCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 20,
              offset: const Offset(0, 10)
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const FaIcon(FontAwesomeIcons.fire, color: kGreenAccent, size: 16),
                    const SizedBox(width: 8),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                              text: "372",
                              style: GoogleFonts.poppins(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: kTextBlack
                              )
                          ),
                          TextSpan(
                              text: "kcal",
                              style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: kTextGrey
                              )
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.calendar_month, color: kTextGrey, size: 16),
                    const SizedBox(width: 4),
                    Text("May", style: GoogleFonts.poppins(color: kTextGrey, fontSize: 14)),
                    const Icon(Icons.keyboard_arrow_down, color: kTextGrey, size: 16),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildCustomBar(
                    icon: FontAwesomeIcons.bone,
                    percent: 0.20,
                    color: Colors.grey.shade400,
                    label: "20%"
                ),
                _buildCustomBar(
                    icon: FontAwesomeIcons.breadSlice,
                    percent: 0.30,
                    color: kLimeGreen,
                    label: "30%"
                ),
                _buildCustomBar(
                    icon: FontAwesomeIcons.utensils,
                    percent: 0.40,
                    color: kBlueAccent,
                    label: "40%"
                ),
                _buildCustomBar(
                    icon: FontAwesomeIcons.leaf,
                    percent: 0.10,
                    color: kGreenAccent,
                    label: "10%"
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 200.ms).scale();
  }

  Widget _buildCustomBar({required IconData icon, required double percent, required Color color, required String label}) {
    const double maxHeight = 160;
    final double barHeight = maxHeight * (percent < 0.2 ? 0.3 : percent);
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 55,
          height: barHeight,
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(20)
          ),
          child: Stack(
            children: [
              Positioned(
                  top: 12,
                  left: 0,
                  right: 0,
                  child: Center(
                      child: FaIcon(icon, color: Colors.white, size: 18)
                  )
              ),
              Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Center(
                      child: Text(
                          label,
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12
                          )
                      )
                  )
              ),
            ],
          ),
        ),
      ],
    ).animate().slideY(begin: 0.5, duration: 600.ms, curve: Curves.easeOut);
  }

  Widget _buildStatsList() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 15,
              offset: const Offset(0, 5)
          ),
        ],
      ),
      child: Column(
        children: [
          _buildStatRow(color: Colors.grey, label: "Fat", value: "201g", percent: 0.45),
          const Divider(height: 16),
          _buildStatRow(color: kLimeGreen, label: "Protein", value: "158g", percent: 0.75),
          const Divider(height: 16),
          _buildStatRow(color: kBlueAccent, label: "Carbs", value: "124g", percent: 0.60),
          const Divider(height: 16),
          _buildStatRow(color: kGreenAccent, label: "Macro", value: "89g", percent: 0.35),
        ],
      ),
    ).animate().fade(delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildStatRow({required Color color, required String label, required String value, required double percent}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(6)
                      )
                  ),
                  const SizedBox(width: 12),
                  Text(
                      label,
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: kTextBlack
                      )
                  ),
                ],
              ),
              Text(
                  value,
                  style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kTextBlack
                  )
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: percent,
            backgroundColor: kGreyBar,
            color: color,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildRecalibrateSlider() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(30)
      ),
      child: Stack(
        children: [
          Center(
              child: Text(
                  "Swipe to re-calibrate",
                  style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500
                  )
              )
          ),
          Positioned(
            left: 4 + dragPosition,
            top: 4,
            bottom: 4,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  dragPosition += details.delta.dx;
                  dragPosition = dragPosition.clamp(0.0, 240.0);
                });
              },
              onHorizontalDragEnd: (details) {
                if (dragPosition > 180) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Recalibrated!"))
                  );
                }
                setState(() => dragPosition = 0.0);
              },
              child: Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle
                ),
                child: const Icon(
                    Icons.keyboard_double_arrow_right,
                    color: Colors.black
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 600.ms).slideY(begin: 0.2);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: CALORIE COMPARISON SCREEN
// ---------------------------------------------------------------------------

class CalorieComparisonScreen extends StatefulWidget {
  const CalorieComparisonScreen({super.key});

  @override
  CalorieComparisonScreenState createState() => CalorieComparisonScreenState();
}

class CalorieComparisonScreenState extends State<CalorieComparisonScreen> {
  Period _selectedPeriod = Period.weekly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              _buildProfileCard(),
              const SizedBox(height: 20),
              _buildPeriodSelector(),
              const SizedBox(height: 20),
              _buildComparisonChart(),
              const SizedBox(height: 20),
              _buildComparisonStats(),
              const SizedBox(height: 16),
              _buildShareButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleButton(
              icon: Icons.arrow_back_ios_new,
              onTap: () => Navigator.pop(context)
          ),
          Text(
            "Compare",
            style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: kTextBlack
            ),
          ),
          CircleButton(
              icon: Icons.filter_list,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Filter options")),
                );
              }
          ),
        ],
      ),
    ).animate().fade().slideY(begin: -0.2);
  }

  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://randomuser.me/api/portraits/men/11.jpg',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Alex Johnson",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kTextBlack,
                  ),
                ),
                Text(
                  "vs. Average User",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: kTextGrey,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kGreenAccent.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "+12%",
              style: GoogleFonts.poppins(
                color: kGreenAccent,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildPeriodSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _buildPeriodTab("Daily", Period.daily),
          _buildPeriodTab("Weekly", Period.weekly),
          _buildPeriodTab("Monthly", Period.monthly),
        ],
      ),
    );
  }

  Widget _buildPeriodTab(String label, Period period) {
    bool isSelected = _selectedPeriod == period;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedPeriod = period),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? kGreenAccent : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: isSelected ? Colors.white : kTextGrey,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildComparisonChart() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Calorie Comparison",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: kTextBlack,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                barTouchData: BarTouchData(enabled: false),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return Text(
                            days[value.toInt()],
                            style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toInt()}',
                          style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                        );
                      },
                      interval: 200,
                    ),
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  horizontalInterval: 200,
                  drawVerticalLine: false,
                ),
                barGroups: List.generate(7, (index) {
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: [350, 420, 380, 450, 520, 480, 400][index].toDouble(),
                        color: kGreenAccent,
                        width: 12,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      BarChartRodData(
                        toY: [380, 400, 420, 480, 500, 460, 380][index].toDouble(),
                        color: kBlueAccent.withAlpha(_alphaFromOpacity(0.5)),
                        width: 12,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                    groupVertically: true,
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem("You", kGreenAccent),
              const SizedBox(width: 20),
              _buildLegendItem("Average", kBlueAccent.withAlpha(_alphaFromOpacity(0.5))),
            ],
          ),
        ],
      ),
    ).animate().fade(delay: 200.ms).scale();
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
      ],
    );
  }

  Widget _buildComparisonStats() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildComparisonMetric("Total", "2,980", "2,820", "+160"),
              _buildComparisonMetric("Daily Avg", "426", "403", "+23"),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildComparisonMetric("Peak Day", "Fri (520)", "Thu (480)", "+40"),
              _buildComparisonMetric("Low Day", "Mon (350)", "Sun (380)", "-30"),
            ],
          ),
        ],
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.1);
  }

  Widget _buildComparisonMetric(String label, String yourValue, String avgValue, String diff) {
    bool isPositive = !diff.startsWith('-');
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
          const SizedBox(height: 4),
          Text(yourValue, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack)),
          Row(
            children: [
              Text("Avg: $avgValue", style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive ? Colors.green.withAlpha(_alphaFromOpacity(0.1)) : Colors.red.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  diff,
                  style: GoogleFonts.poppins(
                    fontSize: 8,
                    color: isPositive ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShareButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Comparison shared!")),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kGreenAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          "Share Results",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fade(delay: 400.ms).slideY(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SHARED COMPONENTS
// ---------------------------------------------------------------------------

class CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const CircleButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(icon, size: 20, color: kTextBlack),
    );
  }
}

class NutrientCard extends StatelessWidget {
  final String title;
  final String current;
  final String total;
  final double percent;
  final Color color;
  const NutrientCard({
    super.key,
    required this.title,
    required this.current,
    required this.total,
    required this.percent,
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 10,
              offset: const Offset(0, 2)
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
              title,
              style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: kTextGrey,
                  fontWeight: FontWeight.w500
              )
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(children: [
              TextSpan(
                  text: current,
                  style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: kTextBlack
                  )
              ),
              TextSpan(
                  text: " / $total",
                  style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: kTextGrey
                  )
              ),
            ]),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
              value: percent,
              backgroundColor: kGreyBar,
              color: color,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3)
          ),
        ],
      ),
    );
  }
}