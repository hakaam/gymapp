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

const Color kPrimaryRed = Color(0xFFFF4B4B);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Color(0xFF1E1E1E);
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);
const Color kCyanAccent = Colors.cyan;
const Color kAmberAccent = Colors.amber;
const Color kPurpleAccent = Colors.purple;

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum Status { pending, completed, active }
enum ResourceCategory { gym, pilates, running }

// ---------------------------------------------------------------------------
// SCREEN 1: EXPLORE DASHBOARD
// ---------------------------------------------------------------------------

class ExploreeeeeeeeScreen extends StatefulWidget {
  const ExploreeeeeeeeScreen({super.key});

  @override
  State<ExploreeeeeeeeScreen> createState() => _ExploreeeeeeeeScreenState();
}

class _ExploreeeeeeeeScreenState extends State<ExploreeeeeeeeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BackButton(),
        ).animate().scale(duration: 400.ms),
        title: Text(
          "Explore",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NutritionScreen())
            ),
            icon: const FaIcon(FontAwesomeIcons.chartLine, color: kPrimaryRed, size: 20),
          ).animate().fadeIn(delay: 300.ms),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 2),
            _buildDateStrip(),
            const SizedBox(height: 6),
            _buildMainGauge(),
            const SizedBox(height: 6),
            _buildFormCheckRow(),
            const SizedBox(height: 5),
            Text(
                "Daily plan",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack)
            ).animate().fadeIn(),
            const SizedBox(height: 10),
            _buildDailyTaskItem("Back Squat", "12 Reps • 105 kcal", Status.completed),
            _buildDailyTaskItem("Bench Press", "10 Reps • 95 kcal", Status.active),
            _buildDailyTaskItem("Deadlift", "8 Reps • 120 kcal", Status.pending),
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
                  "Alex Johnson",
                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
                Text(
                  "Powerlifter • 5 yrs exp",
                  style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kPrimaryRed.withAlpha(_alphaFromOpacity(0.1)),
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
                  "Active",
                  style: GoogleFonts.poppins(color: kPrimaryRed, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildDateStrip() {
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    final dates = ["20", "21", "22", "23", "24", "25", "26"];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) {
          bool isSelected = index == 4; // Friday 24th
          return GestureDetector(
            onTap: () {
              // Handle date selection
            },
            child: Container(
              width: 50,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: isSelected ? kPrimaryRed : Colors.transparent,
                borderRadius: BorderRadius.circular(15),
                border: isSelected ? null : Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.2))),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                      days[index],
                      style: GoogleFonts.poppins(
                          color: isSelected ? kCardWhite : kTextGrey,
                          fontSize: 10
                      )
                  ),
                  Text(
                      dates[index],
                      style: GoogleFonts.poppins(
                          color: isSelected ? kCardWhite : kTextBlack,
                          fontWeight: FontWeight.bold,
                          fontSize: 14
                      )
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: (index * 50).ms),
          );
        },
      ),
    );
  }

  Widget _buildMainGauge() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 10
          )
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            height: 140,
            width: 140,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: 270,
                    sectionsSpace: 0,
                    centerSpaceRadius: 50,
                    sections: [
                      PieChartSectionData(
                          color: kPrimaryRed,
                          value: 75,
                          radius: 10,
                          showTitle: false
                      ),
                      PieChartSectionData(
                          color: kPrimaryRed.withAlpha(_alphaFromOpacity(0.1)),
                          value: 25,
                          radius: 10,
                          showTitle: false
                      ),
                    ],
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.local_fire_department, color: Colors.orange, size: 20),
                    Text(
                        "485",
                        style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: kTextBlack)
                    ),
                    Text(
                        "500 kcal",
                        style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)
                    ),
                  ],
                ),
              ],
            ),
          ).animate().rotate(duration: 800.ms),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    "Powerlifting",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: kTextBlack)
                ),
                Text(
                    "Training style",
                    style: GoogleFonts.poppins(color: kCyanAccent, fontSize: 12)
                ),
                const SizedBox(height: 15),
                Text(
                    "1h 30 min",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)
                ),
                Text(
                    "Duration",
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 10)
                ),
                const SizedBox(height: 15),
                Text(
                    "10",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)
                ),
                Text(
                    "RPE",
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 10)
                ),
              ],
            ).animate().fadeIn(delay: 400.ms).slideX(),
          ),
        ],
      ),
    );
  }

  Widget _buildFormCheckRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          if (index == 0) {
            return _formThumbnail("Check my\nform", Icons.center_focus_weak, true);
          } else if (index == 1) {
            return _formThumbnail("", Icons.play_circle, false,
                img: "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=200");
          } else {
            return _formThumbnail("", Icons.play_circle, false,
                img: "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=200");
          }
        },
      ),
    );
  }

  Widget _formThumbnail(String label, IconData icon, bool isStatic, {String? img}) {
    return Container(
      width: 100,
      height: 100,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
        image: img != null
            ? DecorationImage(
            image: NetworkImage(img),
            fit: BoxFit.cover
        )
            : null,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: kCardWhite, size: 28),
            if (label.isNotEmpty)
              Text(
                  label,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(color: kCardWhite, fontSize: 10)
              ),
          ],
        ),
      ),
    ).animate().scale();
  }

  Widget _buildDailyTaskItem(String title, String sub, Status status) {
    bool isCompleted = status == Status.completed;
    bool isActive = status == Status.active;

    Color statusColor = isCompleted ? Colors.green : (isActive ? kPrimaryRed : kTextGrey);
    String statusText = isCompleted ? "Completed" : (isActive ? "Active" : "Pending");

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.1))),
      ),
      child: Row(
        children: [
          Checkbox(
              value: isCompleted,
              onChanged: (v) {},
              activeColor: kPrimaryRed,
              shape: const CircleBorder()
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    title,
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)
                ),
                Text(
                    sub,
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 12)
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
                color: statusColor.withAlpha(_alphaFromOpacity(0.1)),
                borderRadius: BorderRadius.circular(10)
            ),
            child: Text(
                statusText,
                style: GoogleFonts.poppins(fontSize: 10, color: statusColor, fontWeight: FontWeight.w600)
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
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
                  MaterialPageRoute(builder: (context) => const NutritionScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryRed,
                foregroundColor: kCardWhite,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Nutrition",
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
                  MaterialPageRoute(builder: (context) => const ActivityHistoryScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kPrimaryRed,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: kPrimaryRed, width: 2),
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
    ).animate().fadeIn(delay: 600.ms, duration: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: NUTRITION DASHBOARD
// ---------------------------------------------------------------------------

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack, size: 18),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
            "Nutrition",
            style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18)
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ActivityHistoryScreen())
            ),
            icon: const Icon(Icons.calendar_month, color: kTextBlack),
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildNutritionGauge(),
            const SizedBox(height: 20),
            _buildMealBanner(),
            const SizedBox(height: 20),
            _buildMealCheckList(),
            const SizedBox(height: 20),
            _buildExploreButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionGauge() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
              blurRadius: 20
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          SizedBox(
            height: 120,
            width: 120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 40,
                    sections: [
                      PieChartSectionData(
                          color: kCyanAccent,
                          value: 40,
                          radius: 8,
                          showTitle: false
                      ),
                      PieChartSectionData(
                          color: kAmberAccent,
                          value: 30,
                          radius: 8,
                          showTitle: false
                      ),
                      PieChartSectionData(
                          color: kPurpleAccent,
                          value: 30,
                          radius: 8,
                          showTitle: false
                      ),
                    ],
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                        "640",
                        style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: kTextBlack)
                    ),
                    Text(
                        "1500 kcal",
                        style: GoogleFonts.poppins(fontSize: 9, color: kTextGrey)
                    ),
                  ],
                ),
              ],
            ),
          ).animate().scale(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _macroRow("Carbs", "80/160g", kCyanAccent),
              _macroRow("Proteins", "55/75g", kAmberAccent),
              _macroRow("Fats", "9/30g", kPurpleAccent),
            ],
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
    );
  }

  Widget _macroRow(String label, String val, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Text(
                  label,
                  style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)
              ),
            ],
          ),
          Text(
              val,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12, color: kTextBlack)
          ),
        ],
      ),
    );
  }

  Widget _buildMealBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F7FA),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    "It's time to customize your\nGrocery List & Recipes >",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: kTextBlack)
                ),
                const SizedBox(height: 8),
                Text(
                    "Sep 16 - Sep 20",
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 11)
                ),
              ],
            ),
          ),
          const Icon(Icons.shopping_basket, color: kCyanAccent, size: 40),
        ],
      ),
    ).animate().slideX(begin: 1.0);
  }

  Widget _buildMealCheckList() {
    return Column(
      children: [
        _buildMealItem("10 min • 450 kcal", "Breakfast", true),
        _buildMealItem("15 min • 600 kcal", "Lunch", false),
        _buildMealItem("20 min • 550 kcal", "Dinner", false),
      ],
    );
  }

  Widget _buildMealItem(String sub, String title, bool checked) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kTextGrey)
      ),
      child: Row(
        children: [
          Checkbox(
              value: checked,
              onChanged: (v) {},
              activeColor: kCyanAccent,
              shape: const CircleBorder()
          ),
          const SizedBox(width: 10),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        title,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)
                    ),
                    Text(
                        sub,
                        style: GoogleFonts.poppins(color: kTextGrey, fontSize: 11)
                    )
                  ]
              )
          ),
          const Icon(Icons.chevron_right, color: kTextGrey),
        ],
      ),
    ).animate().fadeIn();
  }

  Widget _buildExploreButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ExploreScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryRed,
          foregroundColor: kCardWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          "Explore Recipes",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: ACTIVITY HISTORY
// ---------------------------------------------------------------------------

class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: kTextBlack),
            onPressed: () => Navigator.pop(context)
        ).animate().fadeIn(),
        title: Text(
            "History",
            style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18)
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _statCard("Total kcal burned", "5,600", Icons.local_fire_department, Colors.orange)),
                const SizedBox(width: 10),
                Expanded(child: _statCard("Days completed", "12 days", Icons.check_circle, Colors.green)),
              ],
            ),
            const SizedBox(height: 20),
            _buildCalendar(),
            const SizedBox(height: 20),
            _buildWorkoutList(),
            const SizedBox(height: 20),
            _buildResourceButton(context),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, String val, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kTextGrey)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                    label,
                    style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)
                ),
                Icon(icon, color: color, size: 16)
              ]
          ),
          const SizedBox(height: 5),
          Text(
              val,
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack)
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: kTextGrey)
      ),
      child: Column(
        children: [
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                    "Sep 1 - Sep 31",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)
                ),
                const Icon(Icons.keyboard_arrow_down)
              ]
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10
            ),
            itemCount: 31,
            itemBuilder: (context, index) {
              bool isToday = index == 23;
              bool isCompleted = [15, 16, 17, 18, 19, 20, 21, 22, 23].contains(index + 1);

              return Container(
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isToday ? kPrimaryRed : (isCompleted ? kPrimaryRed.withAlpha(_alphaFromOpacity(0.1)) : Colors.transparent),
                    border: (!isToday && !isCompleted)
                        ? Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.3)))
                        : null
                ),
                child: Center(
                    child: Text(
                        "${index + 1}",
                        style: GoogleFonts.poppins(
                            color: isToday ? kCardWhite : kTextBlack,
                            fontSize: 12,
                            fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal
                        )
                    )
                ),
              );
            },
          ),
        ],
      ),
    ).animate().fadeIn();
  }

  Widget _buildWorkoutList() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: kTextGrey)
      ),
      child: Column(
        children: [
          _buildHistoryItem(
              "Battle Ropes",
              "30 Reps • 62 kcal",
              "https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
          ),
          const Divider(height: 20),
          _buildHistoryItem(
              "Deadlift",
              "5 Reps • 120 kcal",
              "https://plus.unsplash.com/premium_photo-1663133533310-f3daf82d6c1c?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
          ),
          const Divider(height: 20),
          _buildHistoryItem(
              "Pull-ups",
              "12 Reps • 85 kcal",
              "https://plus.unsplash.com/premium_photo-1658506849805-d403b23d62f4?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String title, String subtitle, String imgUrl) {
    return Row(
      children: [
        ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
                imgUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover
            )
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  title,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)
              ),
              Text(
                  subtitle,
                  style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey)
              ),
            ],
          ),
        ),
        ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryRed,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8)
            ),
            child: Text(
                "Play",
                style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)
            )
        ),
      ],
    );
  }

  Widget _buildResourceButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ResourceScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryRed,
          foregroundColor: kCardWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          "Explore Resources",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: RESOURCE SCREEN
// ---------------------------------------------------------------------------

class ResourceScreen extends StatefulWidget {
  const ResourceScreen({super.key});

  @override
  State<ResourceScreen> createState() => _ResourceScreenState();
}

class _ResourceScreenState extends State<ResourceScreen> {
  final List<String> _selectedTags = ["Gym", "Lose weight"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: kTextBlack),
            onPressed: () => Navigator.pop(context)
        ).animate().fadeIn(),
        title: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
              color: kTextGrey,
              borderRadius: BorderRadius.circular(20)
          ),
          child: const TextField(
            decoration: InputDecoration(
                hintText: "Find resource...",
                border: InputBorder.none,
                icon: Icon(Icons.search, size: 18)
            ),
          ),
        ).animate().fadeIn(delay: 200.ms),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Wrap(
            spacing: 8,
            children: [
              _tagChip("Gym", Colors.green),
              _tagChip("Lose weight", Colors.purple),
              _tagChip("Pilates", Colors.blue),
              _tagChip("Running", Colors.orange),
              _tagChip("Yoga", Colors.teal),
            ],
          ),
          const SizedBox(height: 15),
          _buildArticleCard(
              "Power Moves: Targeted Training",
              "Unlock your full athletic potential with power moves designed to enhance strength...",
              "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=500"
          ),
          const SizedBox(height: 20),
          _buildArticleCard(
              "Stretch & Recover: Guide",
              "Target exercises designed to enhance flexibility and speed up recovery...",
              "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=500"
          ),
          const SizedBox(height: 20),
          _buildArticleCard(
              "HIIT for Beginners",
              "High-intensity interval training to maximize calorie burn in minimal time...",
              "https://images.unsplash.com/photo-1434596922112-19c563067271?w=500"
          ),
          const SizedBox(height: 20),
          _buildExploreRecipesButton(context),
        ],
      ),
    );
  }

  Widget _tagChip(String label, Color color) {
    bool isSelected = _selectedTags.contains(label);
    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedTags.remove(label);
          } else {
            _selectedTags.add(label);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withAlpha(_alphaFromOpacity(0.1)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
            label,
            style: GoogleFonts.poppins(
                color: isSelected ? kCardWhite : color,
                fontSize: 11,
                fontWeight: FontWeight.bold
            )
        ),
      ),
    );
  }

  Widget _buildArticleCard(String title, String desc, String img) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
                blurRadius: 10
            )
          ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                  img,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover
              )
          ),
          const SizedBox(height: 12),
          Text(
              title,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: kTextBlack)
          ),
          const SizedBox(height: 5),
          Text(
              desc,
              style: GoogleFonts.poppins(color: kTextGrey, fontSize: 12)
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1);
  }

  Widget _buildExploreRecipesButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ExploreScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryRed,
          foregroundColor: kCardWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          "Explore Recipes",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 300.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: EXPLORE RECIPES SCREEN
// ---------------------------------------------------------------------------

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selectedFilter = 0; // 0: Meals, 1: Workouts, 2: Challenges

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
                backgroundColor: kTextGrey,
                child: const Icon(Icons.favorite, color: kPrimaryRed, size: 18)
            )
        ).animate().scale(),
        title: Text(
            "Explore",
            style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18)
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                  backgroundColor: kTextGrey,
                  child: const Icon(Icons.tune, color: kTextBlack, size: 18)
              )
          ).animate().scale(delay: 100.ms),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _filterPill("Meals", _selectedFilter == 0),
                _filterPill("Workouts", _selectedFilter == 1),
                _filterPill("Challenges", _selectedFilter == 2),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Text(
                "Power Breakfasts",
                style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: kTextBlack)
            ).animate().fadeIn(delay: 300.ms),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                _recipeItem(
                    "Quinoa Bowl",
                    "20 min",
                    "620 kcal",
                    "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500"
                ),
                const SizedBox(height: 20),
                _recipeItem(
                    "Green Vitality Bowl",
                    "25 min",
                    "540 kcal",
                    "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=500"
                ),
                const SizedBox(height: 20),
                _recipeItem(
                    "Protein Pancakes",
                    "15 min",
                    "480 kcal",
                    "https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=500"
                ),
                const SizedBox(height: 20),
                _recipeItem(
                    "Avocado Toast",
                    "10 min",
                    "350 kcal",
                    "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500"
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterPill(String label, bool active) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (label == "Meals") {
            _selectedFilter = 0;
          } else if (label == "Workouts") {
            _selectedFilter = 1;
          } else if (label == "Challenges") {
            _selectedFilter = 2;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
            color: active ? kTextBlack : kTextGrey,
            borderRadius: BorderRadius.circular(20)
        ),
        child: Text(
            label,
            style: GoogleFonts.poppins(
                color: active ? kCardWhite : kTextBlack,
                fontWeight: FontWeight.w600,
                fontSize: 13
            )
        ),
      ).animate().fadeIn(),
    );
  }

  Widget _recipeItem(String title, String time, String kcal, String img) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
                blurRadius: 15
            )
          ]
      ),
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                  child: Image.network(
                      img,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover
                  )
              ),
              Positioned(
                  top: 15,
                  right: 15,
                  child: CircleAvatar(
                      backgroundColor: kCardWhite.withAlpha(_alphaFromOpacity(0.8)),
                      child: const Icon(Icons.favorite_border, color: kTextBlack, size: 18)
                  )
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                      title,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: kTextBlack)
                  ),
                  Row(
                    children: [
                      _iconBadge(Icons.timer, time),
                      const SizedBox(width: 10),
                      _iconBadge(Icons.local_fire_department, kcal),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.2);
  }

  Widget _iconBadge(IconData icon, String text) {
    return Row(
        children: [
          Icon(icon, size: 14, color: kTextGrey),
          const SizedBox(width: 4),
          Text(
              text,
              style: GoogleFonts.poppins(color: kTextGrey, fontSize: 11)
          )
        ]
    );
  }
}