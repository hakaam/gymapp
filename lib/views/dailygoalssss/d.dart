import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS & ENUMS
// ---------------------------------------------------------------------------

enum MealCategory { all, upcoming, completed }

enum HealthStatus { normal, low, high }

enum RankingPeriod { daily, weekly, monthly }

const String kUserAvatar = "https://randomuser.me/api/portraits/men/11.jpg";

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY GOALS
// ---------------------------------------------------------------------------

class DailyGoalsScreen extends StatefulWidget {
  const DailyGoalsScreen({super.key});

  @override
  State<DailyGoalsScreen> createState() => DailyGoalsScreenState();
}

class DailyGoalsScreenState extends State<DailyGoalsScreen> {
  MealCategory selectedCategory = MealCategory.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: const FaIcon(FontAwesomeIcons.chevronLeft, color: Colors.black, size: 20),
            onPressed: () {
              if (Navigator.canPop(context)) Navigator.pop(context);
            },
          ),
        ).animate().fadeIn().scale(),
        title: Text(
          "Daily goals",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
        ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: GoalGaugeCard(
                      title: "Calories (kcal)",
                      current: "475",
                      total: "1900",
                      color: const Color(0xFFC6FF00),
                      icon: FontAwesomeIcons.boltLightning,
                    ).animate().fadeIn(delay: 300.ms).scale(),
                  ),
                  Expanded(
                    child: GoalGaugeCard(
                      title: "Water (ml)",
                      current: "300",
                      total: "1500",
                      color: const Color(0xFF9D65FF),
                      icon: FontAwesomeIcons.droplet,
                    ).animate().fadeIn(delay: 400.ms).scale(),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Text(
                  "Meal",
                  style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ).animate().fadeIn(delay: 500.ms),
              const SizedBox(height: 6),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _filterPill("All", MealCategory.all),
                    _filterPill("Upcoming", MealCategory.upcoming),
                    _filterPill("Completed", MealCategory.completed),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
              const SizedBox(height: 3),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NutritionDetailScreen())),
                child: const MealSectionCard(
                  title: "Lunch",
                  meal: "Quinoa and Black Bean Bowl",
                  portion: "1 portion",
                  kcal: "450 kcal",
                  carbs: "56g",
                  prot: "14g",
                  fats: "18g",
                  img: "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400",
                ),
              ),
              const MealSectionCard(
                title: "Snack",
                meal: "Apple with Peanut Butter",
                portion: "1 apple",
                kcal: "250 kcal",
                carbs: "25g",
                prot: "8g",
                fats: "16g",
                img: "https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=400",
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFC6FF00),
                      foregroundColor: Colors.black,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatisticsOverviewScreen())),
                    child: Text("View Full Statistics", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  ),
                ),
              ).animate().fadeIn(delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterPill(String label, MealCategory category) {
    bool isSelected = selectedCategory == category;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = category),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF192126) : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: isSelected ? null : Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.white : Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: STATISTICS OVERVIEW
// ---------------------------------------------------------------------------

class StatisticsOverviewScreen extends StatelessWidget {
  const StatisticsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Goals", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert, color: Colors.black)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF2C3E50), Color(0xFF000000)]),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _statItem("START", "94", "kg"),
                    _statItem("CURRENT", "84", "kg", highlight: true),
                    _statItem("TARGET", "80", "kg"),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: 0.1),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Statistics", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                    _dropdownPill("DAY"),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const DateStripWidget(),
              const SizedBox(height: 16),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                children: [
                  const MiniStatCard(title: "HEART RATE", value: "86", unit: "bpm", icon: FontAwesomeIcons.heartPulse, color: Colors.redAccent),
                  const MiniStatCard(title: "SLEEP TIME", value: "7:56", unit: "hours", icon: FontAwesomeIcons.moon, color: Colors.indigoAccent),
                  const GaugeStatCard(title: "TRACKER", value: "6,846", sub: "5,6 km", color: Color(0xFFC6FF00), percent: 0.75),
                  const GaugeStatCard(title: "CALORIES", value: "1,250", sub: "3 of 5 active", color: Color(0xFFC6FF00), percent: 0.45),
                ],
              ),
              const SizedBox(height: 24),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivityStatusScreen())),
                  child: Text("Open Activity status >", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statItem(String label, String val, String unit, {bool highlight = false}) {
    return Column(
      children: [
        Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(val, style: GoogleFonts.poppins(color: highlight ? const Color(0xFFC6FF00) : Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(width: 2),
            Text(unit, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
          ],
        )
      ],
    );
  }

  Widget _dropdownPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFC6FF00).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Text(text, style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
          const Icon(Icons.arrow_drop_down, size: 18),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: ACTIVITY STATUS
// ---------------------------------------------------------------------------

class ActivityStatusScreen extends StatelessWidget {
  const ActivityStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18), onPressed: () => Navigator.pop(context)),
        title: Text("Activity Status", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14.0),
            child: CircleAvatar(radius: 18, backgroundImage: NetworkImage(kUserAvatar)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Row(
                children: const [
                  Expanded(child: ActivityStatusGauge(title: "Walk", val: "1319", unit: "Steps", pct: 0.7, color: Colors.blueAccent)),
                  Expanded(child: ActivityStatusGauge(title: "Sleep", val: "6HR", unit: "20 Sce", pct: 0.45, color: Colors.purpleAccent)),
                ],
              ).animate().fadeIn().slideY(begin: 0.1),
              const SizedBox(height: 16),
              const WorkingProgressCard(),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutDetailScreen())),
                child: const LatestWorkoutCard(),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WeeklyStreakScreen())),
                    child: Text("Weekly Streak View", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WEEKLY STREAK
// ---------------------------------------------------------------------------

class WeeklyStreakScreen extends StatelessWidget {
  const WeeklyStreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18), onPressed: () => Navigator.pop(context)),
        title: Text("Weekly Streak", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz, color: Colors.black))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LeaderboardScreen())),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.blueAccent, size: 28),
                            const SizedBox(width: 10),
                            Text("48%", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text("March 19, Tue 2pm", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: Colors.blueAccent, borderRadius: BorderRadius.circular(20)),
                      child: Text("Normal", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn().slideX(),
            const SizedBox(height: 16),
            const StreakCalendarCard(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: LEADERBOARD SCREEN
// ---------------------------------------------------------------------------

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  RankingPeriod _period = RankingPeriod.weekly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 18), onPressed: () => Navigator.pop(context)),
        title: Text("Leaderboard", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(25)),
              child: Row(
                children: [
                  _periodTab("Daily", RankingPeriod.daily),
                  _periodTab("Weekly", RankingPeriod.weekly),
                  _periodTab("Monthly", RankingPeriod.monthly),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _podiumItem("Jessica", "2nd", "https://randomuser.me/api/portraits/women/44.jpg", 140, Colors.grey),
              _podiumItem("Alex (You)", "1st", kUserAvatar, 170, const Color(0xFFC6FF00)),
              _podiumItem("Mike", "3rd", "https://randomuser.me/api/portraits/men/32.jpg", 120, Colors.brown),
            ],
          ).animate().slideY(begin: 0.3),
          const SizedBox(height: 24),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(35), topRight: Radius.circular(35)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
              ),
              child: ListView(
                children: [
                  _rankRow("4", "Lilly Potter", "14,250 pts", "https://randomuser.me/api/portraits/women/65.jpg"),
                  _rankRow("5", "James Clark", "12,100 pts", "https://randomuser.me/api/portraits/men/22.jpg"),
                  _rankRow("6", "Sarah Wayne", "11,800 pts", "https://randomuser.me/api/portraits/women/33.jpg"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _periodTab(String label, RankingPeriod p) {
    bool active = _period == p;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _period = p),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(color: active ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(25)),
          child: Center(child: Text(label, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13, color: active ? Colors.black : Colors.grey))),
        ),
      ),
    );
  }

  Widget _podiumItem(String name, String rank, String img, double height, Color color) {
    return Column(
      children: [
        CircleAvatar(radius: 30, backgroundImage: NetworkImage(img), ),
        const SizedBox(height: 8),
        Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 4),
        Container(
          width: 80,
          height: height,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: const BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))),
          child: Center(child: Text(rank, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black))),
        ),
      ],
    );
  }

  Widget _rankRow(String rank, String name, String pts, String img) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Row(
        children: [
          Text(rank, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(width: 16),
          CircleAvatar(radius: 20, backgroundImage: NetworkImage(img)),
          const SizedBox(width: 12),
          Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(pts, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: NUTRITION DETAIL SCREEN
// ---------------------------------------------------------------------------

class NutritionDetailScreen extends StatelessWidget {
  const NutritionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 18), onPressed: () => Navigator.pop(context)),
        title: Text("Meal Detail", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                height: 250,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: const DecorationImage(image: NetworkImage("https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=800"), fit: BoxFit.cover),
                ),
              ).animate().fadeIn().scale(),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Quinoa & Black Bean Bowl", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text("450 kcal • High Protein • Vegan", style: GoogleFonts.poppins(color: Colors.grey, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _macroPill("Carbs", "56g", Colors.orange),
                        _macroPill("Protein", "14g", Colors.green),
                        _macroPill("Fats", "18g", Colors.blue),
                      ],
                    ),
                    const SizedBox(height: 32),
                    Text("Ingredients", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    _ingredientItem("Organic Quinoa", "100g"),
                    _ingredientItem("Black Beans", "1/2 cup"),
                    _ingredientItem("Fresh Avocado", "1/2 piece"),
                    _ingredientItem("Cherry Tomatoes", "5 pieces"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _macroPill(String label, String val, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
          Text(label, style: GoogleFonts.poppins(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _ingredientItem(String name, String qty) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          Text(qty, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.grey)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: WORKOUT DETAIL SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailScreen extends StatelessWidget {
  const WorkoutDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 18), onPressed: () => Navigator.pop(context)),
        title: Text("Full Body Warm-up", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: const DecorationImage(image: NetworkImage("https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=800"), fit: BoxFit.cover),
                ),
                child: Center(child: Icon(Icons.play_circle_fill, color: Colors.white.withValues(alpha: 0.8), size: 64)),
              ),
              const SizedBox(height: 24),
              const WorkoutExerciseRow(title: "Jumping Jacks", sub: "3 Sets x 20 Reps", duration: "02:00"),
              const WorkoutExerciseRow(title: "Mountain Climbers", sub: "3 Sets x 15 Reps", duration: "01:30"),
              const WorkoutExerciseRow(title: "Burpees", sub: "2 Sets x 10 Reps", duration: "03:00"),
              const WorkoutExerciseRow(title: "Plank Hold", sub: "2 Sets", duration: "01:00"),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC6FF00), foregroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                    onPressed: () {},
                    child: Text("Finish Workout", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WorkoutExerciseRow extends StatelessWidget {
  final String title;
  final String sub;
  final String duration;
  const WorkoutExerciseRow({super.key, required this.title, required this.sub, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)]),
      child: Row(
        children: [
          Container(width: 45, height: 45, decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.fitness_center)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              Text(sub, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
            ]),
          ),
          Text(duration, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.blueAccent)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SHARED WIDGETS
// ---------------------------------------------------------------------------

class GoalGaugeCard extends StatelessWidget {
  final String title;
  final String current;
  final String total;
  final Color color;
  final IconData icon;

  const GoalGaugeCard({
    super.key,
    required this.title,
    required this.current,
    required this.total,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    double progress = double.parse(current) / double.parse(total);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.poppins(fontSize: 11, color: Colors.black87, fontWeight: FontWeight.w600)),
              FaIcon(icon, size: 14, color: color),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 110,
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: 270,
                    sectionsSpace: 0,
                    centerSpaceRadius: 38,
                    sections: [
                      PieChartSectionData(color: color, value: progress * 100, radius: 10, showTitle: false),
                      PieChartSectionData(color: Colors.white.withValues(alpha: 0.5), value: (1 - progress) * 100, radius: 10, showTitle: false),
                    ],
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(current, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("of $total", style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey[700])),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class MealSectionCard extends StatelessWidget {
  final String title;
  final String meal;
  final String portion;
  final String kcal;
  final String carbs;
  final String prot;
  final String fats;
  final String img;

  const MealSectionCard({
    super.key,
    required this.title,
    required this.meal,
    required this.portion,
    required this.kcal,
    required this.carbs,
    required this.prot,
    required this.fats,
    required this.img,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 7, top: 8, bottom: 5),
          child: Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[800])),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(img, width: 80, height: 80, fit: BoxFit.cover),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(meal, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14), overflow: TextOverflow.ellipsis)),
                        Text(kcal, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13, color: const Color(0xFFC6FF00).withValues(alpha: 0.9))),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(portion, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Text(
                      "C: $carbs • P: $prot • F: $fats",
                      style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[600], fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )
            ],
          ),
        ).animate().fadeIn().slideX(),
      ],
    );
  }
}

class DateStripWidget extends StatelessWidget {
  const DateStripWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final days = ["12", "13", "14", "15", "16", "17", "18"];
    final labels = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(7, (i) {
          bool active = days[i] == "16";
          return Container(
            width: 42,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: active ? const Color(0xFFC6FF00) : Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: active ? [] : [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 5)],
            ),
            child: Column(
              children: [
                Text(labels[i], style: GoogleFonts.poppins(fontSize: 8, color: active ? Colors.black : Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(days[i], style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: active ? Colors.black : Colors.black87)),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class MiniStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  const MiniStatCard({super.key, required this.title, required this.value, required this.unit, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FaIcon(icon, size: 14, color: color),
              const SizedBox(width: 8),
              Text(title, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          Center(
            child: Column(
              children: [
                Text(value, style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold)),
                Text(unit, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class GaugeStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String sub;
  final Color color;
  final double percent;

  const GaugeStatCard({super.key, required this.title, required this.value, required this.sub, required this.color, required this.percent});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 28,
                    sections: [
                      PieChartSectionData(color: color, value: percent * 100, radius: 8, showTitle: false),
                      PieChartSectionData(color: Colors.grey.withValues(alpha: 0.1), value: (1 - percent) * 100, radius: 8, showTitle: false),
                    ],
                  ),
                ),
                Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Center(child: Text(sub, style: GoogleFonts.poppins(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }
}

class ActivityStatusGauge extends StatelessWidget {
  final String title;
  final String val;
  final String unit;
  final double pct;
  final Color color;

  const ActivityStatusGauge({super.key, required this.title, required this.val, required this.unit, required this.pct, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      height: 170,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                PieChart(
                  PieChartData(
                    startDegreeOffset: 180,
                    sectionsSpace: 0,
                    centerSpaceRadius: 35,
                    sections: [
                      PieChartSectionData(color: color, value: pct * 100, radius: 10, showTitle: false),
                      PieChartSectionData(color: Colors.grey.withValues(alpha: 0.1), value: (1 - pct) * 100, radius: 10, showTitle: false),
                      PieChartSectionData(color: Colors.transparent, value: 100, radius: 10, showTitle: false),
                    ],
                  ),
                ),
                Positioned(
                  top: 55,
                  child: Column(
                    children: [
                      Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20)),
                      Text(unit, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class WorkingProgressCard extends StatelessWidget {
  const WorkingProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Working Progress", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text("Weekly", style: GoogleFonts.poppins(fontSize: 11, color: Colors.blueAccent, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: true,
                    color: Colors.blueAccent,
                    barWidth: 4,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(show: true, color: Colors.blueAccent.withValues(alpha: 0.1)),
                    spots: const [FlSpot(0, 1), FlSpot(1, 1.8), FlSpot(2, 1.4), FlSpot(3, 2.5), FlSpot(4, 2.1), FlSpot(5, 3.2), FlSpot(6, 2.8)],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }
}

class LatestWorkoutCard extends StatelessWidget {
  const LatestWorkoutCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 7, bottom: 12),
          child: Text("Latest Workout", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network("https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=100", width: 55, height: 55, fit: BoxFit.cover),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Full Body Warm-up", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
                    Text("140 kcal burn | 20 min", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        )
      ],
    ).animate().fadeIn(delay: 400.ms).slideX();
  }
}

class StreakCalendarCard extends StatelessWidget {
  const StreakCalendarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20)],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _dayItem("12", "SUN"),
                _dayItem("13", "MON", active: true),
                _dayItem("14", "TUE"),
                _dayItem("15", "WED"),
                _dayItem("16", "THU"),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: Colors.blueAccent,
                      barWidth: 5,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(show: true, color: Colors.blueAccent.withValues(alpha: 0.1)),
                      spots: const [FlSpot(0, 1), FlSpot(1, 2.5), FlSpot(2, 2.2), FlSpot(3, 3.8), FlSpot(4, 3.1)],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CircleAvatar(backgroundColor: Colors.white, radius: 18, child: Icon(Icons.chevron_left, color: Colors.blueAccent)),
                  Text("2026, March", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const CircleAvatar(backgroundColor: Colors.white, radius: 18, child: Icon(Icons.chevron_right, color: Colors.blueAccent)),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: 500.ms);
  }

  Widget _dayItem(String d, String label, {bool active = false}) {
    return Column(
      children: [
        if (active) Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.blueAccent, shape: BoxShape.circle)),
        const SizedBox(height: 6),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: active ? Colors.blueAccent : Colors.grey.withValues(alpha: 0.05),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(d, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: active ? Colors.white : Colors.black, fontSize: 16)),
          ),
        ),
        const SizedBox(height: 6),
        Text(label, style: GoogleFonts.poppins(color: active ? Colors.blueAccent : Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
      ],
    );
  }
}