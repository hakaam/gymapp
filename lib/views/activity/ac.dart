import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS & ENUMS
// ---------------------------------------------------------------------------

enum ActivityStatus {
  pending,
  completed,
}

enum WorkoutIntensity {
  low,
  medium,
  high,
}

class DailyActivity {
  final String title;
  final String subtitle;
  final String time;
  final String imageUrl;
  final Color bgColor;

  DailyActivity({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.imageUrl,
    required this.bgColor,
  });
}

class WorkoutSession {
  final String title;
  final String author;
  final String date;
  final String duration;
  final String imageUrl;
  final String tag;
  final WorkoutIntensity intensity;

  WorkoutSession({
    required this.title,
    required this.author,
    required this.date,
    required this.duration,
    required this.imageUrl,
    required this.tag,
    required this.intensity,
  });
}

class ExerciseSet {
  final String name;
  final String reps;
  final String sets;
  final bool isCompleted;

  ExerciseSet({
    required this.name,
    required this.reps,
    required this.sets,
    this.isCompleted = false,
  });
}

const String kUserProfileImage = "https://randomuser.me/api/portraits/men/11.jpg";

// ---------------------------------------------------------------------------
// SCREEN 1: SCHEDULE SCREEN (Entry Point)
// ---------------------------------------------------------------------------

class ActivityScreenmngw extends StatefulWidget {
  const ActivityScreenmngw({super.key});

  @override
  State<ActivityScreenmngw> createState() => _ActivityScreenmngwState();
}

class _ActivityScreenmngwState extends State<ActivityScreenmngw> {
  int _selectedDateIndex = 1; // Default to Monday

  final List<Map<String, dynamic>> _dates = [
    {'day': '09', 'week': 'Sun'},
    {'day': '10', 'week': 'Mon'},
    {'day': '11', 'week': 'Tue'},
    {'day': '12', 'week': 'Wed'},
    {'day': '13', 'week': 'Fri'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false, // Custom handling if needed
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            // Logic to exit app or go back if pushed
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Monday, 10 May 2026",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ).animate().fadeIn().slideX(),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DashboardScreen()),
              );
            },
            icon: const FaIcon(FontAwesomeIcons.chartBar, color: Colors.grey),
          ).animate().shake(delay: 500.ms),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date Selector
              SizedBox(
                height: 85,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _dates.length,
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedDateIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedDateIndex = index),
                      child: Container(
                        width: 60,
                        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                        padding: const EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFFF7E55)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _dates[index]['day'],
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _dates[index]['week'],
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: isSelected ? Colors.white : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ).animate().scale(delay: (50 * index).ms),
                    );
                  },
                ),
              ),

              const SizedBox(height: 2),

              // Activity Section
              _buildSectionHeader("Activity", "Show all"),
              ActivityItemCard(
                title: "Crunch",
                subtitle: "10 sets abs crunch",
                time: "06.00 AM",
                color: const Color(0xFFFFF3E0),
                iconUrl: "https://cdn-icons-png.flaticon.com/512/2548/2548535.png",
                delay: 100,
              ),
              ActivityItemCard(
                title: "Cycling",
                subtitle: "15km cycle riding",
                time: "07.00 AM",
                color: const Color(0xFFEDE7F6),
                iconUrl: "https://cdn-icons-png.flaticon.com/512/2972/2972185.png",
                delay: 200,
              ),

              const SizedBox(height: 2),

              // Meal Section
              _buildSectionHeader("Meal", "Show all"),
              ActivityItemCard(
                title: "Breakfast",
                subtitle: "Tea, Bread, Idli, egg",
                time: "8.00 AM",
                color: const Color(0xFFFFF8E1),
                iconUrl: "https://cdn-icons-png.flaticon.com/512/887/887396.png",
                delay: 300,
              ),
              ActivityItemCard(
                title: "Lunch",
                subtitle: "2- Sabji, Roti, Dal, Rice",
                time: "12.00 PM",
                color: const Color(0xFFE8EAF6),
                iconUrl: "https://cdn-icons-png.flaticon.com/512/135/135620.png",
                delay: 400,
              ),
              ActivityItemCard(
                title: "Dinner",
                subtitle: "Chicken, egg, salad",
                time: "8.30 PM",
                color: const Color(0xFFFFEBEE),
                iconUrl: "https://cdn-icons-png.flaticon.com/512/1046/1046751.png",
                delay: 500,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 7.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          Text(
            action,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF8B78FF),
            ),
          ),
        ],
      ).animate().fadeIn(),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: DASHBOARD SCREEN
// ---------------------------------------------------------------------------

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ["All type", "Yoga", "Cycling", "Swim", "CrossFit"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Monday, 16 Oct.",
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
            Text(
              "Hello, Alex!",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: const NetworkImage(kUserProfileImage),
            ).animate().scale(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Activity Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Activity Status",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ).animate().fadeIn(),

              const SizedBox(height: 4),

              // Activity Rings Cards
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ActivityRingCard(
                      label: "Jogging",
                      value: "22.7",
                      unit: "km",
                      color: const Color(0xFF8B78FF),
                      progress: 75,
                    ),
                    ActivityRingCard(
                      label: "Cycling",
                      value: "73.2",
                      unit: "km",
                      color: const Color(0xFF5AFFAC),
                      progress: 60,
                    ),
                    ActivityRingCard(
                      label: "Swim",
                      value: "3.8",
                      unit: "km",
                      color: const Color(0xFFE993FF),
                      progress: 45,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 1),

              // Weekly Stats Chart
              Container(
                width: double.infinity,
                height: 200,
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Weekly Progress", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 10),
                    Expanded(
                      child: BarChart(
                        BarChartData(
                          titlesData: FlTitlesData(
                            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const titles = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                                  if (value.toInt() < titles.length) {
                                    return Text(titles[value.toInt()], style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey));
                                  }
                                  return const SizedBox.shrink();
                                },
                              ),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          gridData: const FlGridData(show: false),
                          barGroups: [
                            _makeBarData(0, 5, const Color(0xFF8B78FF)),
                            _makeBarData(1, 8, const Color(0xFF5AFFAC)),
                            _makeBarData(2, 6, const Color(0xFFE993FF)),
                            _makeBarData(3, 4, const Color(0xFFFF7E55)),
                            _makeBarData(4, 9, const Color(0xFF8B78FF)),
                            _makeBarData(5, 7, const Color(0xFF5AFFAC)),
                            _makeBarData(6, 10, const Color(0xFFE993FF)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

              const SizedBox(height: 1),

              // Workouts Header
              Text(
                "Workouts",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(),


              // Filter Chips
              SizedBox(
                height: 55,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  itemBuilder: (context, index) {
                    bool isSelected = _selectedFilterIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilterIndex = index),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                        decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFF192126) : Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            border: isSelected
                                ? null
                                : Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                            boxShadow: isSelected ? [] : [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              )
                            ]
                        ),
                        child: Center(
                          child: Text(
                            _filters[index],
                            style: GoogleFonts.poppins(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ).animate().fade(delay: (50 * index).ms),
                    );
                  },
                ),
              ),

              const SizedBox(height: 1),

              // Workout Cards List
              WorkoutCard(
                days: "3 Days",
                title: "Stretching",
                author: "Zaina Riddle",
                dateTime: "Friday, 20 Oct.",
                duration: "60 mins",
                imageUrl: "https://images.unsplash.com/photo-1601422407692-ec4eeec1d9b3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80",
                tag: "Popular",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WorkoutDetailScreen()),
                  );
                },
              ),
              WorkoutCard(
                days: "5 Days",
                title: "CrossFit",
                author: "Lilian Hanson",
                dateTime: "Friday, 20 Oct.",
                duration: "60 mins",
                imageUrl: "https://images.unsplash.com/photo-1601422407692-ec4eeec1d9b3?ixlib=rb-4.0.3&auto=format&fit=crop&w=600&q=80",
                tag: "High Intensity",
                isCircularTag: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WorkoutDetailScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  BarChartGroupData _makeBarData(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 12,
          borderRadius: BorderRadius.circular(6),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 10,
            color: Colors.grey.withValues(alpha: 0.1),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT DETAIL SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailScreen extends StatelessWidget {
  const WorkoutDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero Image
              Container(
                height: 220,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(
                          "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
                          fit: BoxFit.cover,
                        ),
                      ),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.3),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.play_arrow, color: Colors.white, size: 40),
                        ),
                      ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                    ],
                  ),
                ),
              ).animate().fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 2),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Body Workout",
                          style: GoogleFonts.poppins(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            const FaIcon(FontAwesomeIcons.fire, size: 14, color: Colors.orange),
                            const SizedBox(width: 4),
                            Text(
                              "450 kcal",
                              style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
                            ),
                            const SizedBox(width: 12),
                            const FaIcon(FontAwesomeIcons.clock, size: 14, color: Colors.blue),
                            const SizedBox(width: 4),
                            Text(
                              "45 Mins",
                              style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
                            ),
                          ],
                        )
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F7FA),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Medium",
                        style: GoogleFonts.poppins(
                          color: Colors.cyan[800],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 6),

              // Heart Rate Chart
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                padding: const EdgeInsets.all(16),
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.monitor_heart, color: Colors.redAccent),
                        const SizedBox(width: 8),
                        Text("Heart Rate", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: LineChart(
                        LineChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          lineBarsData: [
                            LineChartBarData(
                              spots: const [
                                FlSpot(0, 80),
                                FlSpot(1, 100),
                                FlSpot(2, 90),
                                FlSpot(3, 130),
                                FlSpot(4, 110),
                                FlSpot(5, 140),
                                FlSpot(6, 120),
                              ],
                              isCurved: true,
                              color: Colors.redAccent,
                              barWidth: 3,
                              dotData: const FlDotData(show: false),
                              belowBarData: BarAreaData(
                                show: true,
                                color: Colors.redAccent.withValues(alpha: 0.1),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 3),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7.0),
                child: Text("Sets", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 2),

              // Sets List
              _buildSetItem("Warm up", "05:00", "01", true),
              _buildSetItem("Jumping Jack", "12x", "03", true),
              _buildSetItem("Skipping", "15x", "02", false),
              _buildSetItem("Squats", "20x", "04", false),
              _buildSetItem("Arm Raises", "10x", "02", false),

              const SizedBox(height: 30),

              // Start Button
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                height: 60,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7E55),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 5,
                    shadowColor: const Color(0xFFFF7E55).withValues(alpha: 0.4),
                  ),
                  child: Text(
                    "Start Workout",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ).animate().slideY(begin: 1.0, curve: Curves.easeOutBack),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSetItem(String title, String reps, String sets, bool completed) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color: completed ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Icon(
                completed ? Icons.check : Icons.fitness_center,
                color: completed ? Colors.green : Colors.orange,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  "$reps • $sets Sets",
                  style: GoogleFonts.poppins(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Colors.grey[400],
          ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SHARED CUSTOM WIDGETS
// ---------------------------------------------------------------------------

class ActivityItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final Color color;
  final String iconUrl;
  final int delay;

  const ActivityItemCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.color,
    required this.iconUrl,
    this.delay = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
            ),
            padding: const EdgeInsets.all(10),
            child: Image.network(
              iconUrl,
              errorBuilder: (c, o, s) => const Icon(Icons.broken_image, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Text(
            time,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1, duration: 400.ms, delay: delay.ms).fadeIn();
  }
}

class ActivityRingCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final Color color;
  final double progress;

  const ActivityRingCard({
    super.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.color,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 180,
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Spacer(),
          SizedBox(
            height: 100,
            width: 100,
            child: Stack(
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: 270,
                    sectionsSpace: 0,
                    centerSpaceRadius: 35,
                    sections: [
                      PieChartSectionData(
                        color: color,
                        value: progress,
                        radius: 10,
                        showTitle: false,
                        titleStyle: const TextStyle(fontSize: 0),
                      ),
                      PieChartSectionData(
                        color: color.withValues(alpha: 0.2),
                        value: 100 - progress,
                        radius: 10,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        value,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        unit,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    ).animate().scale(duration: 400.ms);
  }
}

class WorkoutCard extends StatelessWidget {
  final String days;
  final String title;
  final String author;
  final String dateTime;
  final String duration;
  final String imageUrl;
  final String tag;
  final bool isCircularTag;
  final VoidCallback? onTap;

  const WorkoutCard({
    super.key,
    required this.days,
    required this.title,
    required this.author,
    required this.dateTime,
    required this.duration,
    required this.imageUrl,
    required this.tag,
    this.isCircularTag = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        days,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isCircularTag ? const Color(0xFFE0F7FA) : const Color(0xFFFCE4EC),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            if (!isCircularTag)
                              Icon(Icons.flash_on, size: 14, color: Colors.pink.shade400),
                            if (isCircularTag)
                              const FaIcon(FontAwesomeIcons.arrowsRotate, size: 12, color: Colors.cyan),
                            const SizedBox(width: 4),
                            Text(
                              tag,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: isCircularTag ? Colors.cyan.shade800 : Colors.pink.shade400,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    author,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.black87),
                      const SizedBox(width: 6),
                      Text(
                        dateTime,
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (!isCircularTag) ...[
                    Row(
                      children: [
                        const Icon(Icons.access_time, size: 16, color: Colors.black87),
                        const SizedBox(width: 6),
                        Text(
                          duration,
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ]
                ],
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              height: 140,
              width: 100,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(color: Colors.grey[200]),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideX(begin: 0.2, duration: 500.ms),
          ],
        ),
      ).animate().fadeIn(duration: 600.ms),
    );
  }
}