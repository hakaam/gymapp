import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).round();

// ---------------------------------------------------------------------------
// DATA MODELS
// ---------------------------------------------------------------------------

class GymClass {
  final String title;
  final String difficulty;
  final String trainerName;
  final String time;
  final String duration;
  final String location;
  final String imageUrl;
  final double price;

  GymClass({
    required this.title,
    required this.difficulty,
    required this.trainerName,
    required this.time,
    required this.duration,
    required this.location,
    required this.imageUrl,
    required this.price,
  });
}

class PricingPlan {
  final String title;
  final String price;
  final List<String> features;
  final bool isPopular;

  PricingPlan({
    required this.title,
    required this.price,
    required this.features,
    this.isPopular = false,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: CLASS SCHEDULE
// ---------------------------------------------------------------------------

class ClassScheduleScreen extends StatefulWidget {
  const ClassScheduleScreen({super.key});

  @override
  State<ClassScheduleScreen> createState() => _ClassScheduleScreenState();
}

class _ClassScheduleScreenState extends State<ClassScheduleScreen> {
  int _selectedDateIndex = 4;

  final List<Map<String, String>> _dates = [
    {'day': '11', 'week': 'W'},
    {'day': '12', 'week': 'T'},
    {'day': '13', 'week': 'F'},
    {'day': '14', 'week': 'S'},
    {'day': '15', 'week': 'S'},
    {'day': '16', 'week': 'M'},
    {'day': '17', 'week': 'T'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(180),
        child: Container(
          padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
          decoration: const BoxDecoration(
            color: Color(0xFF6B5DD3),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Container(
                      height: 45,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "All Classes",
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF6B5DD3),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Icon(Icons.arrow_drop_down, color: Color(0xFF6B5DD3)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.calendar_today_outlined, color: Colors.white),
                ],
              ).animate().fadeIn(),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_dates.length, (index) {
                  bool isSelected = _selectedDateIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDateIndex = index),
                    child: Column(
                      children: [
                        Text(
                          _dates[index]['week']!,
                          style: GoogleFonts.poppins(
                            color: Colors.white.withAlpha(_alphaFromOpacity(isSelected ? 1.0 : 0.6)),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.black : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _dates[index]['day']!,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().scale(delay: (index * 50).ms);
                }),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          _buildTimeSection("08:00"),
          _buildClassCard(
            title: "Zumba",
            difficulty: "Medium",
            diffColor: Colors.orangeAccent,
            info: "with Daniel · 45 min",
            onTap: () => _navToDetails(context, "Zumba"),
          ),

          _buildClassCard(
            title: "TRX",
            difficulty: "Hard",
            diffColor: Colors.redAccent,
            info: "with Samantha · 1 h",
            onTap: () => _navToDetails(context, "TRX"),
          ),

          _buildTimeSection("08:30"),
          _buildClassCard(
            title: "Yoga",
            difficulty: "Easy",
            diffColor: Colors.green,
            info: "with Samantha +2 · 45 min · Online",
            onTap: () => _navToDetails(context, "Yoga"),
          ),

          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            color: Colors.grey[100],
            child: Text(
              "09:00 — You already have plans for this time",
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.black54),
            ),
          ).animate().fadeIn(),

          _buildClassCard(
            title: "Zoomba",
            difficulty: "Medium",
            diffColor: Colors.orangeAccent,
            info: "with Daniel · 45 min",
            isFaded: true,
            onTap: () {},
          ),

          _buildClassCard(
            title: "TRX",
            difficulty: "Hard",
            diffColor: Colors.redAccent,
            info: "with Samantha · 1 h",
            isFaded: true,
            onTap: () {},
          ),

          _buildTimeSection("10:00"),
          _buildClassCard(
            title: "Yoga",
            difficulty: "Easy",
            diffColor: Colors.green,
            info: "with Daniel · 45 min · Online",
            onTap: () => _navToDetails(context, "Yoga"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        child: const Icon(Icons.filter_list, color: Color(0xFFDAFD3D)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FilterScreen()),
          );
        },
      ).animate().scale(delay: 500.ms),
    );
  }

  void _navToDetails(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ClassDetailsScreen(
          gymClass: GymClass(
            title: title,
            difficulty: "Intermediate",
            trainerName: "David Lewis",
            time: "06:00 AM",
            duration: "45 min",
            location: "Studio A",
            imageUrl: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
            price: 1800,
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSection(String time) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8, left: 8),
      child: Text(
        time,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          color: Colors.black54,
        ),
      ),
    ).animate().fadeIn();
  }

  Widget _buildClassCard({
    required String title,
    required String difficulty,
    required Color diffColor,
    required String info,
    bool isFaded = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isFaded ? Colors.white.withAlpha(_alphaFromOpacity(0.6)) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(_alphaFromOpacity(isFaded ? 0.04 : 0.12)),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
          border: Border.all(color: Colors.grey.withAlpha(_alphaFromOpacity(0.12))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isFaded ? Colors.grey : Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: diffColor.withAlpha(_alphaFromOpacity(0.12)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        difficulty,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: diffColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      info,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[400]),
          ],
        ),
      ),
    ).animate().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: CLASS DETAILS
// ---------------------------------------------------------------------------

class ClassDetailsScreen extends StatelessWidget {
  final GymClass gymClass;

  const ClassDetailsScreen({super.key, required this.gymClass});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 300,
            child: Image.network(
              gymClass.imageUrl,
              fit: BoxFit.cover,
            ).animate().fadeIn(duration: 800.ms),
          ),
          Positioned(
            top: 40,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleBtn(Icons.close, () => Navigator.pop(context)),
                Row(
                  children: [
                    _circleBtn(Icons.ios_share, () {}),
                    const SizedBox(width: 8),
                    _circleBtn(Icons.star_border, () {}),
                  ],
                ),
              ],
            ),
          ),
          Positioned.fill(
            top: 220,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              gymClass.title,
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "${gymClass.difficulty} · ${gymClass.duration}",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ).animate().fadeIn().slideY(begin: 0.2),

                    const SizedBox(height: 20),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const TrainerProfileScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[50],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey[200]!),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                "https://randomuser.me/api/portraits/men/32.jpg",
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    gymClass.trainerName,
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: Colors.amber, size: 14),
                                      Text(
                                        " 4.8 (124 reviews)",
                                        style: GoogleFonts.poppins(
                                          fontSize: 12,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 200.ms),

                    const SizedBox(height: 20),

                    _buildDetailRow(Icons.calendar_today, "Date", "Monday, Jan 15, 2026"),
                    _buildDetailRow(Icons.access_time, "Time", gymClass.time),
                    _buildDetailRow(Icons.location_on_outlined, "Location", gymClass.location),
                    _buildDetailRow(Icons.person_outline, "Capacity", "18/20 spots filled"),

                    const SizedBox(height: 24),

                    Text(
                      "About this class",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "High-intensity interval training designed to push your limits and maximize calorie burn. This class combines cardio and strength exercises for a full-body workout.",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.04)),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  )
                ],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CreditPacksScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFDAFD3D),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Book class",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ).animate().slideY(begin: 1.0, end: 0.0),
          ),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFDAFD3D).withAlpha(_alphaFromOpacity(0.2)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.black, size: 20),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX(delay: 100.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: TRAINER PROFILE
// ---------------------------------------------------------------------------

class TrainerProfileScreen extends StatelessWidget {
  const TrainerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Trainer Profile",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 200,
              width: double.infinity,
              child: Image.network(
                "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&q=80&w=800",
                fit: BoxFit.cover,
              ),
            ).animate().fadeIn(),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: const NetworkImage("https://randomuser.me/api/portraits/men/32.jpg"),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "David Lewis",
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Certified Personal Trainer",
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 16),
                                Text(
                                  " 4.8 (124 reviews)",
                                  style: GoogleFonts.poppins(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 24),

                  Text(
                    "About",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 300.ms),

                  const SizedBox(height: 8),

                  Text(
                    "David is a certified personal trainer with over 10 years of experience in fitness coaching. Specializing in HIIT, strength training, and functional fitness, he has helped hundreds of clients achieve their fitness goals.",
                    style: GoogleFonts.poppins(height: 1.5, color: Colors.grey[700]),
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Specialties",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    children: [
                      _buildSpecialtyChip("HIIT"),
                      _buildSpecialtyChip("Strength"),
                      _buildSpecialtyChip("Yoga"),
                      _buildSpecialtyChip("Pilates"),
                      _buildSpecialtyChip("Cardio"),
                    ],
                  ).animate().fadeIn(delay: 600.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Upcoming Classes",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 700.ms),

                  const SizedBox(height: 12),

                  _buildClassItem("Zumba", "Today, 08:00 AM"),
                  _buildClassItem("TRX", "Today, 10:30 AM"),
                  _buildClassItem("Yoga", "Tomorrow, 09:00 AM"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialtyChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFDAFD3D).withAlpha(_alphaFromOpacity(0.2)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: GoogleFonts.poppins(fontSize: 12)),
    );
  }

  Widget _buildClassItem(String title, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          Text(time, style: GoogleFonts.poppins(color: Colors.grey)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: FILTERS
// ---------------------------------------------------------------------------

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final List<String> _activities = ["HIIT", "Yoga", "Spin", "Strength", "Pilates", "Boxing"];
  final List<String> _selectedActivities = ["Strength"];

  final List<String> _coaches = ["Sarah Johnson", "Maria Garcia", "Chris Hena", "David Lewis", "Emma Wilson"];
  final List<String> _selectedCoaches = ["David Lewis"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Filters",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedActivities.clear();
                _selectedCoaches.clear();
              });
            },
            child: Text(
              "Reset",
              style: GoogleFonts.poppins(color: const Color(0xFF6B5DD3)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle("Activity type"),
              ..._activities.map((a) => _buildCheckbox(a, _selectedActivities)),

              const SizedBox(height: 24),

              _buildSectionTitle("Coach"),
              ..._coaches.map((c) => _buildCheckbox(c, _selectedCoaches)),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDAFD3D),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              "Show Results",
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCheckbox(String label, List<String> selectedList) {
    bool isSelected = selectedList.contains(label);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedList.remove(label);
          } else {
            selectedList.add(label);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFDAFD3D) : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isSelected ? const Color(0xFFDAFD3D) : Colors.grey.shade400,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.black)
                  : null,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: CREDIT PACKS
// ---------------------------------------------------------------------------

class CreditPacksScreen extends StatelessWidget {
  const CreditPacksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Credit packs",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildPackCard(
                context,
                title: "Try pack",
                price: "400",
                features: ["1 class credit", "Valid for 7 days", "Use for any group class"],
                color: Colors.white,
              ),
              _buildPackCard(
                context,
                title: "Starter pack",
                price: "1 800",
                features: ["5 class credits", "360 per class (save 200)", "Valid for 30 days", "Use for any group class"],
                color: Colors.white,
                isPopular: true,
              ),
              _buildPackCard(
                context,
                title: "Value pack",
                price: "3 500",
                features: ["10 class credits", "350 per class (save 500)", "Valid for 60 days", "Priority booking"],
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPackCard(BuildContext context, {
    required String title,
    required String price,
    required List<String> features,
    required Color color,
    bool isPopular = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: isPopular ? Border.all(color: const Color(0xFFDAFD3D), width: 2) : Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(_alphaFromOpacity(0.08)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPopular)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFDAFD3D),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "MOST POPULAR",
                style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "৳ $price",
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              children: [
                const Icon(Icons.check, size: 16, color: Colors.green),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(f, style: GoogleFonts.poppins(fontSize: 14)),
                ),
              ],
            ),
          )),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PaymentMethodScreen(planTitle: title, planPrice: price)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDAFD3D),
                foregroundColor: Colors.black,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              ),
              child: Text("Select plan", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: PAYMENT METHOD
// ---------------------------------------------------------------------------

class PaymentMethodScreen extends StatefulWidget {
  final String planTitle;
  final String planPrice;

  const PaymentMethodScreen({
    super.key,
    required this.planTitle,
    required this.planPrice,
  });

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selectedMethod = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Choose payment method",
              style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              "Select how you'd like to pay",
              style: GoogleFonts.poppins(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Order summary", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.planTitle, style: GoogleFonts.poppins(color: Colors.grey[700])),
                      Text("৳ ${widget.planPrice}", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      Text("৳ ${widget.planPrice}", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildMethodOption(
              index: 0,
              icon: Icons.credit_card,
              title: "Pay online",
              subtitle: "Credit/Debit card",
            ),
            const SizedBox(height: 12),
            _buildMethodOption(
              index: 1,
              icon: Icons.store_mall_directory_outlined,
              title: "Pay at club",
              subtitle: "Generate a payment request and pay at gym",
            ),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PaymentProcessingScreen(
                      planTitle: widget.planTitle,
                      planPrice: widget.planPrice,
                      paymentMethod: _selectedMethod == 0 ? "Online" : "At Club",
                    )),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDAFD3D),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
                child: Text("Pay & book class", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodOption({
    required int index,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    bool isSelected = _selectedMethod == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = index),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFDAFD3D).withAlpha(_alphaFromOpacity(0.12)) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFA6C521) : Colors.grey[300]!,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFA6C521) : Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: isSelected ? Colors.white : Colors.black),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            if (isSelected) const Icon(Icons.check_circle, color: Color(0xFFA6C521)),
          ],
        ),
      ).animate().fadeIn(delay: (index * 100).ms),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: PAYMENT PROCESSING
// ---------------------------------------------------------------------------

class PaymentProcessingScreen extends StatefulWidget {
  final String planTitle;
  final String planPrice;
  final String paymentMethod;

  const PaymentProcessingScreen({
    super.key,
    required this.planTitle,
    required this.planPrice,
    required this.paymentMethod,
  });

  @override
  State<PaymentProcessingScreen> createState() => _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => PaymentSuccessScreen(
            planTitle: widget.planTitle,
            planPrice: widget.planPrice,
            paymentMethod: widget.paymentMethod,
          )),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: CircularProgressIndicator(
                color: const Color(0xFFDAFD3D),
                strokeWidth: 6,
                backgroundColor: Colors.grey[200],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              "Processing payment",
              style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "Please wait while we process your payment...",
              style: GoogleFonts.poppins(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(
              "Amount: ৳ ${widget.planPrice}",
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
          ],
        ).animate().fadeIn(),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: PAYMENT SUCCESS
// ---------------------------------------------------------------------------

class PaymentSuccessScreen extends StatelessWidget {
  final String planTitle;
  final String planPrice;
  final String paymentMethod;

  const PaymentSuccessScreen({
    super.key,
    required this.planTitle,
    required this.planPrice,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Color(0xFFDAFD3D),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, size: 40, color: Colors.black),
            ).animate().scale(curve: Curves.elasticOut),
            const SizedBox(height: 24),
            Text(
              "Payment successful!",
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Your purchase has been confirmed.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _row("Plan", planTitle),
                  const SizedBox(height: 12),
                  _row("Amount Paid", "৳ $planPrice"),
                  const SizedBox(height: 12),
                  _row("Payment Method", paymentMethod),
                  const SizedBox(height: 12),
                  _row("Date", "Jan 14, 2026"),
                  const SizedBox(height: 12),
                  _row("Credits Added", planTitle == "Try pack" ? "1 credit" :
                  planTitle == "Starter pack" ? "5 credits" : "10 credits"),
                ],
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => const ClassScheduleScreen()),
                          (Route<dynamic> route) => false
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDAFD3D),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 0,
                ),
                child: Text("Browse Classes", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CreditPacksScreen()),
                );
              },
              child: Text(
                  "View more plans",
                  style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.w600)
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.poppins(color: Colors.grey)),
        Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
      ],
    );
  }
}