import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Enum following naming conventions
enum GymLevel { allLevel, beginner, intermediate, advanced }

// --- DATA MODEL FOR SEARCH FUNCTIONALITY ---
class GymData {
  final String title;
  final String location;
  final String rating;
  final String imageUrl;

  GymData({
    required this.title,
    required this.location,
    required this.rating,
    required this.imageUrl,
  });
}

// --- DUMMY DATA LIST ---
final List<GymData> allGyms = [
  GymData(
    title: "Planet Fitness & Spa",
    location: "California, NY",
    rating: "4.5",
    imageUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop",
  ),
  GymData(
    title: "Mid City Training Center",
    location: "Downtown, NY",
    rating: "4.8",
    imageUrl: "https://plus.unsplash.com/premium_photo-1753211478057-13792c81570f?q=80&w=1434&auto=format&fit=crop",
  ),
  GymData(
    title: "Iron Paradise Gym",
    location: "Westside, CA",
    rating: "4.9",
    imageUrl: "https://plus.unsplash.com/premium_photo-1753211478193-72f3564cfe46?q=80&w=1869&auto=format&fit=crop",
  ),
  GymData(
    title: "Gold's Gym Elite",
    location: "Venice Beach, CA",
    rating: "4.7",
    imageUrl: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800",
  ),
  GymData(
    title: "Anytime Fitness",
    location: "Brooklyn, NY",
    rating: "4.2",
    imageUrl: "https://images.unsplash.com/photo-1540497077202-7c8a3999166f?w=800",
  ),
];

// ---------------------------------------------------------------------------
// SCREEN 1: GYM SEARCH SCREEN (Functional Search Added)
// ---------------------------------------------------------------------------

class GymSearchScreen extends StatefulWidget {
  const GymSearchScreen({super.key});

  @override
  State<GymSearchScreen> createState() => _GymSearchScreenState();
}

class _GymSearchScreenState extends State<GymSearchScreen> {
  // This list holds the data that matches the search query
  List<GymData> _foundGyms = [];

  @override
  void initState() {
    // Initially, show all gyms
    _foundGyms = allGyms;
    super.initState();
  }

  // This function is called whenever the text field changes
  void _runFilter(String enteredKeyword) {
    List<GymData> results = [];
    if (enteredKeyword.isEmpty) {
      // If the search field is empty or contains only whitespace, display all users
      results = allGyms;
    } else {
      results = allGyms
          .where((gym) =>
          gym.title.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    // Refresh the UI
    setState(() {
      _foundGyms = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2ECC71);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ).animate().fadeIn().slideX(begin: -0.5),
        centerTitle: true,
        title: Text(
          "Search Gym",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(duration: 500.ms),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TrainerAnalyticsScreen()),
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.5),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Functional Search Bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: TextField(
                onChanged: (value) => _runFilter(value), // Calls the filter function
                decoration: InputDecoration(
                  hintText: "Search for gyms...",
                  hintStyle: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                  icon: const Icon(Icons.search, color: Colors.grey),
                ),
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

            const SizedBox(height: 2),

            // Filters Row (Visual only)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  _FilterChip(icon: Icons.tune, label: "Filter", onTap: () {}),
                  _FilterChip(icon: Icons.sort, label: "Sort", onTap: () {}),
                  _FilterChip(icon: Icons.fitness_center, label: "All Levels", onTap: () {}),
                  _FilterChip(icon: Icons.map_outlined, label: "Map View", onTap: () {}),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 3),

            // Results Counter
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Search Result", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                Text("${_foundGyms.length} founds", style: GoogleFonts.poppins(color: primaryGreen, fontWeight: FontWeight.w600)),
              ],
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 4),

            // Display Filtered List
            if (_foundGyms.isNotEmpty)
              ..._foundGyms.asMap().entries.map((entry) {
                int idx = entry.key;
                GymData gym = entry.value;
                return GymResultCard(
                  title: gym.title,
                  location: gym.location,
                  rating: gym.rating,
                  imageUrl: gym.imageUrl,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const GymDetailScreen())),
                  index: idx,
                );
              })
            else
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(
                  child: Column(
                    children: [
                      const Icon(Icons.search_off, size: 50, color: Colors.grey),
                      Text("No gyms found", style: GoogleFonts.poppins(color: Colors.grey)),
                    ],
                  ),
                ),
              ).animate().fadeIn(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// GYM CARD COMPONENT
// ---------------------------------------------------------------------------

class GymResultCard extends StatelessWidget {
  final String title;
  final String location;
  final String rating;
  final String imageUrl;
  final VoidCallback onTap;
  final int index;

  const GymResultCard({
    super.key,
    required this.title,
    required this.location,
    required this.rating,
    required this.imageUrl,
    required this.onTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                imageUrl,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 160,
                    width: double.infinity,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.broken_image, color: Colors.grey),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 18),
                    Text(" $rating", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, color: Colors.grey, size: 16),
                const SizedBox(width: 4),
                Text(location, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 50.ms).slideY(begin: 0.1); // Reduced delay for smoother filtering
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: GYM DETAIL SCREEN
// ---------------------------------------------------------------------------

class GymDetailScreen extends StatelessWidget {
  const GymDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryGreen = Color(0xFF2ECC71);

    return Scaffold(
      body: Stack(
        children: [
          // Background Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 350,
            child: Image.network(
              "https://images.unsplash.com/photo-1593079831268-3381b0db4a77?w=800",
              fit: BoxFit.cover,
            ).animate().fadeIn(),
          ),

          // Content
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                expandedHeight: 300,
                leading: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withValues(alpha: 0.8),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Mid City Training", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                              Text("California, New York", style: GoogleFonts.poppins(color: Colors.grey)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: primaryGreen.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                            child: Text("Open", style: GoogleFonts.poppins(color: primaryGreen, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ).animate().fadeIn(),
                      const SizedBox(height: 20),
                      Text("Description", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 8),
                      Text(
                        "Experience the best-in-class fitness equipment and personalized training programs. Our gym offers a variety of amenities to ensure your workout is productive and enjoyable.",
                        style: GoogleFonts.poppins(color: Colors.grey, height: 1.5),
                      ).animate().fadeIn(delay: 200.ms),
                      const SizedBox(height: 24),
                      Text("Amenities", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _AmenityIcon(icon: FontAwesomeIcons.wifi, label: "Free WiFi"),
                          _AmenityIcon(icon: FontAwesomeIcons.shower, label: "Showers"),
                          _AmenityIcon(icon: FontAwesomeIcons.bottleWater, label: "Water"),
                        ],
                      ).animate().fadeIn(delay: 400.ms),
                      const SizedBox(height: 24),
                      Text("Special Programs", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(height: 12),
                      _ProgramTile(
                        title: "Hypertrophy Program",
                        trainer: "Coach Marcus",
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutPlanScreen())),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom Bar
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))],
              ),
              child: Row(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Subscription", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                      Text("\$49.99/mo", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20)),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const BookingConfirmationScreen())),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Text("Reserve Now", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: BOOKING CONFIRMATION SCREEN
// ---------------------------------------------------------------------------

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Confirmation", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF2ECC71),
                child: Icon(Icons.check, size: 50, color: Colors.white),
              ),
            ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
            const SizedBox(height: 24),
            Text("Booking Successful!", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
            Text("You are ready to sweat!", style: GoogleFonts.poppins(color: Colors.grey)),
            const SizedBox(height: 32),

            // Profile Info Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Alex Johnson", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text("Premium Member", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 24),

            // Chart Container
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Gym Popularity (Today)", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 150,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.blue, width: 12)]),
                          BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 12, color: Colors.blue, width: 12)]),
                          BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 5, color: Colors.blue, width: 12)]),
                          BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 15, color: Colors.redAccent, width: 12)]),
                          BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 10, color: Colors.blue, width: 12)]),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text("Peak time predicted at 6:00 PM", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms),

            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const TrainerAnalyticsScreen())),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("View My Stats"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: TRAINER ANALYTICS SCREEN
// ---------------------------------------------------------------------------

class TrainerAnalyticsScreen extends StatelessWidget {
  const TrainerAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Performance", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.pop(context)),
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
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Weekly Progress", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("Keep going, Alex!", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                      const Icon(FontAwesomeIcons.trophy, color: Colors.amber),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: [
                              const FlSpot(0, 3),
                              const FlSpot(1, 4.5),
                              const FlSpot(2, 4),
                              const FlSpot(3, 6),
                              const FlSpot(4, 5.5),
                              const FlSpot(5, 8),
                            ],
                            isCurved: true,
                            color: const Color(0xFF6366F1),
                            barWidth: 4,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(show: true, color: const Color(0xFF6366F1).withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2),

            const SizedBox(height: 24),
            Text("Upcoming Sessions", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 12),

            _SessionCard(title: "Upper Body Strength", time: "Tomorrow, 08:00 AM", trainer: "Coach Marcus"),
            _SessionCard(title: "Endurance Cardio", time: "Fri, 05:00 PM", trainer: "Coach Sarah"),

            const SizedBox(height: 24),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: Colors.white70),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Your body fat percentage decreased by 2% this month.",
                      style: GoogleFonts.poppins(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: WORKOUT PLAN SCREEN
// ---------------------------------------------------------------------------

class WorkoutPlanScreen extends StatelessWidget {
  const WorkoutPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hypertrophy Plan", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Current Phase", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
                Text("Muscle Growth II", style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                const LinearProgressIndicator(value: 0.6, backgroundColor: Colors.white24, valueColor: AlwaysStoppedAnimation(Colors.white)),
                const SizedBox(height: 8),
                Text("60% of program completed", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ).animate().fadeIn(),

          const SizedBox(height: 16),
          Text("Today's Exercises", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 12),

          _ExerciseCard(name: "Barbell Bench Press", sets: "4 Sets x 8-12 Reps", icon: FontAwesomeIcons.dumbbell),
          _ExerciseCard(name: "Incline Dumbbell Flys", sets: "3 Sets x 15 Reps", icon: FontAwesomeIcons.bolt),
          _ExerciseCard(name: "Cable Crossovers", sets: "3 Sets x 15 Reps", icon: FontAwesomeIcons.circleNodes),
          _ExerciseCard(name: "Tricep Pushdowns", sets: "4 Sets x 12 Reps", icon: FontAwesomeIcons.anchor),

          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(18),
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            child: Text("Start Workout", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HELPER COMPONENTS
// ---------------------------------------------------------------------------

class _FilterChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _FilterChip({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey.shade700),
            const SizedBox(width: 6),
            Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade700)),
          ],
        ),
      ),
    );
  }
}

class _AmenityIcon extends StatelessWidget {
  final IconData icon;
  final String label;

  const _AmenityIcon({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            FaIcon(icon, size: 20, color: Colors.grey),
            const SizedBox(height: 6),
            Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

class _ProgramTile extends StatelessWidget {
  final String title;
  final String trainer;
  final VoidCallback onTap;

  const _ProgramTile({required this.title, required this.trainer, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                Text("by $trainer", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final String title;
  final String time;
  final String trainer;

  const _SessionCard({required this.title, required this.time, required this.trainer});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.calendar_today, color: Colors.orange, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                Text(time, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final String name;
  final String sets;
  final IconData icon;

  const _ExerciseCard({required this.name, required this.sets, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFF6366F1).withValues(alpha: 0.1),
            child: FaIcon(icon, size: 16, color: const Color(0xFF6366F1)),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              Text(sets, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.check_circle_outline, color: Colors.grey, size: 20),
        ],
      ),
    );
  }
}