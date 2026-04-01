import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// CONSTANTS
// ---------------------------------------------------------------------------

const Color kThemeBg = Color(0xFFFDEBFF); // Soft Lavender Pink
const Color kAccentRed = Color(0xFFFF5277);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black;
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFDEBFF);

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum ClassCategory { all, yoga, pilates, amrap }

// ---------------------------------------------------------------------------
// SCREEN 1: GYM SCHEDULE DASHBOARD
// ---------------------------------------------------------------------------

class GymScheduleScreen extends StatefulWidget {
  const GymScheduleScreen({super.key});

  @override
  State<GymScheduleScreen> createState() => GymScheduleScreenState();
}

class GymScheduleScreenState extends State<GymScheduleScreen> {
  ClassCategory selectedCategory = ClassCategory.all;
  int selectedDate = 16;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: BackButton(),
        title: Text(
          "Gym Schedule",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),

      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 3),
            _buildMonthSelector(),
            const SizedBox(height: 6),
            _buildDateStrip(),
            const SizedBox(height: 7),
            _buildCategoryFilter(),
            const SizedBox(height: 6),
            _buildClassList(),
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
                  "Welcome back, Jonathan!",
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: kTextGrey),
                ),
                Text(
                  "Ready for today's workout?",
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kAccentRed.withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.fitness_center, color: kAccentRed, size: 20),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildMonthSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: kCardWhite.withAlpha(_alphaFromOpacity(0.5)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(FontAwesomeIcons.calendar, size: 16, color: kAccentRed),
              const SizedBox(width: 8),
              Text(
                "September, 2025",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: kTextBlack),
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: kCardWhite,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chevron_left, size: 16),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: kAccentRed,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chevron_right, size: 16, color: kCardWhite),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms);
  }


  Widget _buildDateStrip() {
    final List<Map<String, dynamic>> dates = [
      {"day": "Sun", "date": 15},
      {"day": "Mon", "date": 16},
      {"day": "Tue", "date": 17},
      {"day": "Wed", "date": 18},
      {"day": "Thu", "date": 19},
      {"day": "Fri", "date": 20},
      {"day": "Sat", "date": 21},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedDate == dates[index]["date"];
          return GestureDetector(
            onTap: () => setState(() => selectedDate = dates[index]["date"]),
            child: Container(
              width: 60,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? kTextBlack : kCardWhite.withAlpha(_alphaFromOpacity(0.5)),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                      dates[index]["day"],
                      style: GoogleFonts.poppins(
                          color: isSelected ? kCardWhite.withAlpha(_alphaFromOpacity(0.7)) : kTextGrey,
                          fontSize: 12
                      )
                  ),
                  Text(
                      "${dates[index]["date"]}",
                      style: GoogleFonts.poppins(
                          color: isSelected ? kCardWhite : kTextBlack,
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                      )
                  ),
                ],
              ),
            ),
          ).animate().scale(delay: (index * 50).ms);
        },
      ),
    );
  }

  Widget _buildCategoryFilter() {
    final List<Map<String, dynamic>> categories = [
      {"label": "All", "count": "235", "category": ClassCategory.all},
      {"label": "Yoga", "count": "15", "category": ClassCategory.yoga},
      {"label": "Pilates", "count": "26", "category": ClassCategory.pilates},
      {"label": "Amrap", "count": "27", "category": ClassCategory.amrap},
      {"label": "Cardio", "count": "42", "category": ClassCategory.all},
      {"label": "Strength", "count": "38", "category": ClassCategory.all},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedCategory == categories[index]["category"];
          return GestureDetector(
            onTap: () => setState(() => selectedCategory = categories[index]["category"]),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? kTextBlack : kCardWhite.withAlpha(_alphaFromOpacity(0.5)),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: kCardWhite, width: 1.5),
              ),
              child: Row(
                children: [
                  Text(
                      categories[index]["label"],
                      style: GoogleFonts.poppins(
                          color: isSelected ? kCardWhite : kTextBlack,
                          fontWeight: FontWeight.w600,
                          fontSize: 13
                      )
                  ),
                  const SizedBox(width: 6),
                  Text(
                      categories[index]["count"],
                      style: GoogleFonts.poppins(
                          color: isSelected ? kCardWhite.withAlpha(_alphaFromOpacity(0.7)) : kTextGrey,
                          fontSize: 12
                      )
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: (index * 50 + 600).ms);
        },
      ),
    );
  }

  Widget _buildClassList() {
    return Column(
      children: [
        WorkoutCard(
          title: "Yoga Class",
          time: "06:00 am - 8:00 am",
          location: "Large hall",
          level: "Beginner",
          rating: "5.0",
          imageUrl: "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=600",
          index: 0,
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ClassDetailScreen())
          ),
        ),
        WorkoutCard(
          title: "Cardio Blast",
          time: "09:00 am - 09:45 am",
          location: "Central hall",
          level: "Beginner",
          rating: "4.7",
          imageUrl: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=600",
          index: 1,
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ClassDetailScreen())
          ),        ),
        WorkoutCard(
          title: "Weightlifting",
          time: "10:30 am - 12:00 pm",
          location: "Power zone",
          level: "Advanced",
          rating: "5.0",
          imageUrl: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=600",
          index: 2,
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ClassDetailScreen())
          ),        ),
      ],
    );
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
                  MaterialPageRoute(builder: (context) => const ClassDetailScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kAccentRed,
                foregroundColor: kCardWhite,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "View Details",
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
                  MaterialPageRoute(builder: (context) => const CoachProfileScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kAccentRed,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: kAccentRed, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Coach Profile",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 800.ms, duration: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// WORKOUT CARD COMPONENT
// ---------------------------------------------------------------------------

class WorkoutCard extends StatelessWidget {
  final String title;
  final String time;
  final String location;
  final String level;
  final String rating;
  final String imageUrl;
  final int index;
  final VoidCallback onTap;

  const WorkoutCard({
    super.key,
    required this.title,
    required this.time,
    required this.location,
    required this.level,
    required this.rating,
    required this.imageUrl,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 200,
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withAlpha(_alphaFromOpacity(0.2)),
                Colors.black.withAlpha(_alphaFromOpacity(0.6))
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                      color: kAccentRed,
                      borderRadius: BorderRadius.circular(20)
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: kCardWhite, size: 14),
                      const SizedBox(width: 4),
                      Text(
                          rating,
                          style: GoogleFonts.poppins(
                              color: kCardWhite,
                              fontWeight: FontWeight.bold,
                              fontSize: 12
                          )
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        title,
                        style: GoogleFonts.poppins(
                            color: kCardWhite,
                            fontSize: 24,
                            fontWeight: FontWeight.bold
                        )
                    ),
                    Text(
                        time,
                        style: GoogleFonts.poppins(
                            color: kCardWhite.withAlpha(_alphaFromOpacity(0.7)),
                            fontSize: 14
                        )
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _tag(location),
                        const SizedBox(width: 8),
                        _tag(level),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 12,
                right: 12,
                child: GestureDetector(
                  onTap: onTap,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                        color: kAccentRed,
                        shape: BoxShape.circle
                    ),
                    child: const Icon(Icons.add, color: kCardWhite),
                  ).animate().scale(delay: 400.ms),
                ),
              )
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: (index * 150).ms).slideX(begin: 0.1, end: 0);
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
          color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
          borderRadius: BorderRadius.circular(10)
      ),
      child: Text(
          text,
          style: GoogleFonts.poppins(color: kCardWhite, fontSize: 11)
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: CLASS DETAIL
// ---------------------------------------------------------------------------

class ClassDetailScreen extends StatefulWidget {
  const ClassDetailScreen({super.key});

  @override
  State<ClassDetailScreen> createState() => _ClassDetailScreenState();
}

class _ClassDetailScreenState extends State<ClassDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          "Class Details",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 20),
        ).animate().fadeIn(),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        actions: [
          const Icon(FontAwesomeIcons.bell, color: kTextBlack, size: 20).animate().shake(),
          const SizedBox(width: 15),
          const Icon(FontAwesomeIcons.ellipsis, color: kTextBlack, size: 20),
          const SizedBox(width: 16),
        ],
      ),
      body: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: MediaQuery.of(context).size.height * 0.85,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: kCardWhite,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40)
            ),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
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
                            "Yoga Class",
                            style: GoogleFonts.poppins(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: kTextBlack
                            )
                        ),
                        Text(
                            "September 16, Monday",
                            style: GoogleFonts.poppins(color: kTextGrey, fontSize: 14)
                        ),
                      ],
                    ),
                  ],
                ).animate().fadeIn().slideY(begin: 0.1),

                const SizedBox(height: 24),

                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.network(
                    "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=800",
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ).animate().fadeIn(delay: 200.ms).scale(),

                const SizedBox(height: 24),

                Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage("https://randomuser.me/api/portraits/women/44.jpg"),
                    ).animate().fadeIn(delay: 300.ms).scale(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              "Coach",
                              style: GoogleFonts.poppins(color: kTextGrey, fontSize: 12)
                          ),
                          Text(
                              "Grace Mitchell",
                              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack)
                          ),
                          Row(
                            children: [
                              ...List.generate(5, (i) => const Icon(Icons.star, color: kAccentRed, size: 14)),
                              const SizedBox(width: 4),
                              Text(
                                  "4.5",
                                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12)
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const CoachProfileScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                            color: kTextGrey.withAlpha(_alphaFromOpacity(0.05)),
                            shape: BoxShape.circle
                        ),
                        child: const Icon(Icons.chat_bubble_outline),
                      ).animate().fadeIn(delay: 400.ms),
                    ),
                  ],
                ),

                const Divider(height: 40),

                _detailRow(Icons.access_time, "06:00 am - 8:00 am, 2h training", 500.ms),
                const SizedBox(height: 12),
                _detailRow(Icons.location_on_outlined, "Large hall, Main Building", 600.ms),
                const SizedBox(height: 12),
                _detailRow(Icons.people_outline, "12 spots available", 700.ms),
                const SizedBox(height: 12),
                _detailRow(Icons.emoji_events_outlined, "Beginner friendly", 800.ms),

                const SizedBox(height: 24),

                Text(
                  "Perfect for beginners or anyone looking to reduce stress, improve flexibility, and find inner balance. Expect a soothing atmosphere, minimal effort, and maximum relaxation. This class focuses on gentle stretches, breathing techniques, and meditation.",
                  style: GoogleFonts.poppins(color: kTextBlack, fontSize: 14, height: 1.5),
                ).animate().fadeIn(delay: 900.ms),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Class added to your schedule!")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kAccentRed,
                      foregroundColor: kCardWhite,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 0,
                    ),
                    child: const Text(
                        "+ Add to my schedule",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
                    ),
                  ),
                ).animate().fadeIn(delay: 1000.ms).slideY(begin: 0.5),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String text, Duration delay) {
    return Row(
      children: [
        Icon(icon, size: 20, color: kAccentRed),
        const SizedBox(width: 10),
        Text(
            text,
            style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500, color: kTextBlack)
        ),
      ],
    ).animate().fadeIn(delay: delay);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: COACH PROFILE
// ---------------------------------------------------------------------------

class CoachProfileScreen extends StatefulWidget {
  const CoachProfileScreen({super.key});

  @override
  State<CoachProfileScreen> createState() => _CoachProfileScreenState();
}

class _CoachProfileScreenState extends State<CoachProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Coach Profile",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 20),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          const Icon(FontAwesomeIcons.share, color: kTextBlack, size: 20).animate().scale(delay: 300.ms),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildProfileCard(),
            const SizedBox(height: 20),
            _buildStatsRow(),
            const SizedBox(height: 24),
            _buildAboutSection(),
            const SizedBox(height: 24),
            _buildSpecialties(),
            const SizedBox(height: 24),
            _buildUpcomingClasses(),
            const SizedBox(height: 20),
            _buildBookButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  'https://randomuser.me/api/portraits/women/44.jpg',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ).animate().scale(delay: 100.ms),
              Positioned(
                bottom: 0,
                right: 30,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check, color: kCardWhite, size: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            "Grace Mitchell",
            style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          Text(
            "Yoga & Pilates Instructor",
            style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(5, (i) => const Icon(Icons.star, color: kAccentRed, size: 18)),
              const SizedBox(width: 8),
              Text(
                "4.5",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: kTextBlack),
              ),
              const SizedBox(width: 4),
              Text(
                "(128 reviews)",
                style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildStatsRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem("Classes", "1,248"),
          _buildStatItem("Students", "2.5k"),
          _buildStatItem("Years", "8"),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: kTextBlack),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "About",
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 8),
          Text(
            "Grace is a certified yoga and pilates instructor with over 8 years of experience. She specializes in helping beginners build a strong foundation and advanced practitioners refine their technique. Her classes focus on mindfulness, proper alignment, and creating a supportive community.",
            style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey, height: 1.5),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildSpecialties() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Specialties",
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _specialtyChip("Hatha Yoga"),
              _specialtyChip("Vinyasa Flow"),
              _specialtyChip("Pilates Mat"),
              _specialtyChip("Meditation"),
              _specialtyChip("Prenatal Yoga"),
              _specialtyChip("Yin Yoga"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _specialtyChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: kAccentRed.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 12, color: kAccentRed, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildUpcomingClasses() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Upcoming Classes",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "View All",
                  style: GoogleFonts.poppins(color: kAccentRed, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildClassItem("Morning Yoga", "Mon, Wed, Fri • 7:00 AM", "12 spots"),
          const Divider(height: 20),
          _buildClassItem("Pilates Flow", "Tue, Thu • 6:00 PM", "8 spots"),
          const Divider(height: 20),
          _buildClassItem("Weekend Retreat", "Sat • 9:00 AM", "5 spots"),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms);
  }

  Widget _buildClassItem(String title, String time, String spots) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14, color: kTextBlack),
            ),
            Text(
              time,
              style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.green.withAlpha(_alphaFromOpacity(0.1)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            spots,
            style: GoogleFonts.poppins(fontSize: 10, color: Colors.green, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildBookButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Booking request sent to coach!")),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kAccentRed,
          foregroundColor: kCardWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          "Book a Session",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1);
  }
}