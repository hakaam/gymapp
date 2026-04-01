import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper to convert opacity 0.0-1.0 to 0-255 alpha
int _alphaFromOpacity(double opacity) => (opacity * 255).round();

// --- SCREEN 1: HEART RATE LIVE (LIGHT THEME) ---

class HeartRateLiveScreen extends StatelessWidget {
  const HeartRateLiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // No background color in Scaffold as per instructions
      appBar: AppBar(
        // Transparent AppBar as per instructions
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                blurRadius: 10,
              )
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 16),
            onPressed: () {},
          ),
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text("Heart Rate", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.settings, color: Colors.black, size: 20),
              onPressed: () {},
            ),
          ).animate().fadeIn(duration: 400.ms).scale(),
        ],
      ),
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1594381898411-846e7d193883?q=80&w=1000&auto=format&fit=crop',
              fit: BoxFit.cover,
            ),
          ),
          // Light Gradient Overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withAlpha(_alphaFromOpacity(0.4)),
                  Colors.transparent,
                  Colors.white.withAlpha(_alphaFromOpacity(0.95)),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(Icons.favorite, color: Color(0xFFFF4B4B), size: 35)
                        .animate(onPlay: (controller) => controller.repeat(reverse: true))
                        .scale(begin: const Offset(1, 1), end: const Offset(1.3, 1.3), duration: 500.ms),
                    const SizedBox(width: 12),
                    const Text(
                      "112",
                      style: TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: Colors.white),
                    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.3, end: 0),
                    const Padding(
                      padding: EdgeInsets.only(top: 25),
                      child: Text("bpm", style: TextStyle(fontSize: 24, color: Colors.white70)),
                    ),
                  ],
                ),
                const Text(
                  "Currently doing: Boxing",
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                ).animate().fadeIn(delay: 300.ms),
                const Spacer(),
                // Floating Action Button
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HeartRateStatsScreen()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      color: Color(0xFFC6FF00),
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15, spreadRadius: 2)],
                    ),
                    child: const Icon(Icons.add, size: 35, color: Colors.black),
                  ).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2.seconds),
                ),
                const SizedBox(height: 30),
                // Light Stats Row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: LiveStatCard(
                          label: "Pressure",
                          value: "112",
                          unit: "mmHg",
                          icon: Icons.monitor_heart,
                          accentColor: Colors.green,
                        ).animate().slideX(begin: -0.5, end: 0),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: LiveStatCard(
                          label: "Oxygen",
                          value: "97",
                          unit: "spO2",
                          icon: Icons.water_drop,
                          accentColor: Colors.blue,
                        ).animate().slideX(begin: 0.5, end: 0),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LiveStatCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final IconData icon;
  final Color accentColor;

  const LiveStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.black54, fontSize: 15, fontWeight: FontWeight.w600)),
              Icon(icon, color: accentColor, size: 18),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: const TextStyle(color: Colors.black, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(unit, style: const TextStyle(color: Colors.black38, fontSize: 13)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- SCREEN 2: HEART RATE STATS (LIGHT THEME) ---

class HeartRateStatsScreen extends StatelessWidget {
  const HeartRateStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 16),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: const Text("Heart Rate Stats", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.sliders, color: Colors.black, size: 18),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Devices Horizontal List
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  DeviceWidget(
                    name: "Apple Watch 6",
                    battery: "96%",
                    health: "96%",
                    isSelected: true,
                    imgUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  ).animate().fadeIn().slideX(begin: 0.2),
                  DeviceWidget(
                    name: "Fitbit Sense",
                    battery: "75%",
                    health: "82%",
                    isSelected: false,
                    imgUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  ).animate().fadeIn(delay: 100.ms).slideX(begin: 0.2),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Light Chart Card
            Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.03)), blurRadius: 20)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.favorite, color: Colors.red, size: 18),
                          SizedBox(width: 6),
                          Text("112", style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
                          Text(" bpm", style: TextStyle(color: Colors.black38, fontSize: 14)),
                        ],
                      ).animate().fadeIn(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.calendar_month, color: Colors.black54, size: 14),
                            SizedBox(width: 6),
                            Text("Week", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
                            Icon(Icons.keyboard_arrow_down, color: Colors.black54, size: 14),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: FlTitlesData(
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              getTitlesWidget: (val, meta) => Text("${val.toInt()}", style: const TextStyle(color: Colors.black26, fontSize: 10)),
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (val, meta) {
                                const days = ["MO", "TU", "WE", "TH", "FR", "SA", "SU"];
                                if (val.toInt() >= 0 && val.toInt() < days.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(days[val.toInt()], style: const TextStyle(color: Colors.black45, fontSize: 10, fontWeight: FontWeight.bold)),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _buildBarGroup(0, 85),
                          _buildBarGroup(1, 105, isHighlighted: true),
                          _buildBarGroup(2, 70),
                          _buildBarGroup(3, 90),
                          _buildBarGroup(4, 95),
                          _buildBarGroup(5, 110),
                          _buildBarGroup(6, 100),
                        ],
                      ),
                    ).animate().scaleY(begin: 0, end: 1, duration: 1.seconds, curve: Curves.easeOutQuart),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // History Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Heart Rate History", style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(onPressed: () {}, child: const Text("View All", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            _buildHistoryItem("Pre-Workout stretch", "89bpm", "92ms", const Color(0xFFC6FF00), 1),
            _buildHistoryItem("HIIT cardio interval", "111bpm", "78ms", Colors.blueAccent, 2),
            _buildHistoryItem("Lower Body Training", "96bpm", "55ms", Colors.orangeAccent, 3),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double y, {bool isHighlighted = false}) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: isHighlighted ? const Color(0xFFC6FF00) : const Color(0xFFE0E0E0),
          width: 20,
          borderRadius: BorderRadius.circular(6),
        )
      ],
    );
  }

  Widget _buildHistoryItem(String title, String bpm, String hrv, Color trendColor, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withAlpha(_alphaFromOpacity(0.05))),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.show_chart, color: Colors.redAccent, size: 14),
                    const SizedBox(width: 4),
                    Text(bpm, style: const TextStyle(color: Colors.black38, fontSize: 12)),
                    const SizedBox(width: 15),
                    const Icon(Icons.favorite, color: Colors.black26, size: 14),
                    const SizedBox(width: 4),
                    Text(hrv, style: const TextStyle(color: Colors.black38, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: SizedBox(
              height: 40,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [FlSpot(0, 1), FlSpot(1, 3), FlSpot(2, 2), FlSpot(3, 4)],
                      isCurved: true,
                      color: trendColor,
                      barWidth: 3,
                      dotData: const FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    ).animate().fadeIn(delay: (index * 150).ms).slideX(begin: 0.1, end: 0);
  }
}

class DeviceWidget extends StatelessWidget {
  final String name;
  final String battery;
  final String health;
  final bool isSelected;
  final String imgUrl;

  const DeviceWidget({
    super.key,
    required this.name,
    required this.battery,
    required this.health,
    required this.isSelected,
    required this.imgUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFC6FF00) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: isSelected
            ? [BoxShadow(color: const Color(0xFFC6FF00).withAlpha(_alphaFromOpacity(0.3)), blurRadius: 10)]
            : [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(imgUrl, width: 55, height: 55, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.bolt, size: 14, color: Colors.black54),
                    Text(battery, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                    const SizedBox(width: 12),
                    const Icon(Icons.check_circle, size: 14, color: Colors.black54),
                    const SizedBox(width: 4),
                    Text(health, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}