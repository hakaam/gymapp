import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// ENUMS & MODELS
// ---------------------------------------------------------------------------

enum Preference { vegetarian, keto, vegan, paleo, glutenFree, none }
enum MealType { breakfast, lunch, dinner, snacks }

class MealPlanItem {
  final String day;
  final String mealName;
  final MealType type;
  final String calories;

  MealPlanItem({
    required this.day,
    required this.mealName,
    required this.type,
    required this.calories,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: NUTRITION DASHBOARD
// ---------------------------------------------------------------------------

class NutritionDashboardScreen extends StatefulWidget {
  const NutritionDashboardScreen({super.key});

  @override
  State<NutritionDashboardScreen> createState() => NutritionDashboardScreenState();
}

class NutritionDashboardScreenState extends State<NutritionDashboardScreen> {
  int activeTab = 0;

  @override
  Widget build(BuildContext context) {
    const Color limeAccent = Color(0xFFD0FD3E);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: true, // Functional back button for first screen
        title: Row(
          children: [
            BackButton(),
            const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ).animate().scale(duration: 400.ms),
            const SizedBox(width: 12),
            Text(
              "Nutrition Hub",
              style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
            ).animate().fadeIn(delay: 200.ms),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NutritionStatsScreen())),
            icon: const FaIcon(FontAwesomeIcons.chartSimple, size: 18, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0), // Screen padding
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    _buildTab("Meal Plans", 0),
                    _buildTab("Meal Ideas", 1),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),

              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PreferenceSurveyScreen())),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    image: const DecorationImage(
                      image: NetworkImage("https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=600"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Colors.black.withValues(alpha: 0.7), Colors.transparent],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(color: limeAccent, borderRadius: BorderRadius.circular(8)),
                          child: const Text("Plan Generator", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(height: 8),
                        const Text("Custom Weekly Meal Plan", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        const Text("Based on your preferences", style: TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),

              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.only(left: 7),
                child: Text("Recommended", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              _recipeListItem("Greek Yogurt Delights", "6 Mins • 200 Cal", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=200"),
              _recipeListItem("Honey Baked Salmon", "30 Mins • 350 Cal", "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200"),_recipeListItem("Greek Yogurt Delights", "6 Mins • 200 Cal", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=200"),
              _recipeListItem("Honey Baked Salmon", "30 Mins • 350 Cal", "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200"),_recipeListItem("Greek Yogurt Delights", "6 Mins • 200 Cal", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=200"),
              _recipeListItem("Honey Baked Salmon", "30 Mins • 350 Cal", "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200"),_recipeListItem("Greek Yogurt Delights", "6 Mins • 200 Cal", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=200"),
              _recipeListItem("Honey Baked Salmon", "30 Mins • 350 Cal", "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200"),_recipeListItem("Greek Yogurt Delights", "6 Mins • 200 Cal", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=200"),
              _recipeListItem("Honey Baked Salmon", "30 Mins • 350 Cal", "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200"),_recipeListItem("Greek Yogurt Delights", "6 Mins • 200 Cal", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=200"),
              _recipeListItem("Honey Baked Salmon", "30 Mins • 350 Cal", "https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=200"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    bool isSelected = activeTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => activeTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFD0FD3E) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ),
    );
  }

  Widget _recipeListItem(String title, String info, String img) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(img, width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(info, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    ).animate().fadeIn().slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: PREFERENCE SURVEY
// ---------------------------------------------------------------------------

class PreferenceSurveyScreen extends StatefulWidget {
  const PreferenceSurveyScreen({super.key});

  @override
  State<PreferenceSurveyScreen> createState() => PreferenceSurveyScreenState();
}

class PreferenceSurveyScreenState extends State<PreferenceSurveyScreen> {
  Preference selectedPref = Preference.none;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text("Survey", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 7),
              child: Text("Dietary Preferences", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
            ).animate().fadeIn(),
            Padding(
              padding: const EdgeInsets.only(left: 7),
              child: const Text("Customize your meal plan generator", style: TextStyle(color: Colors.grey)),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 2.5,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                padding: const EdgeInsets.symmetric(horizontal: 7),
                children: [
                  _prefTile("Vegetarian", Preference.vegetarian),
                  _prefTile("Keto Diet", Preference.keto),
                  _prefTile("Vegan Only", Preference.vegan),
                  _prefTile("Paleo", Preference.paleo),
                  _prefTile("Gluten-Free", Preference.glutenFree),
                  _prefTile("Standard", Preference.none),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 16),
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const GeneratingPlanScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD0FD3E),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("Generate Plan", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().slideY(begin: 1),
          ],
        ),
      ),
    );
  }

  Widget _prefTile(String label, Preference pref) {
    bool isSelected = selectedPref == pref;
    return GestureDetector(
      onTap: () => setState(() => selectedPref = pref),
      child: AnimatedContainer(
        duration: 200.ms,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFD0FD3E).withValues(alpha: 0.2) : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? const Color(0xFFD0FD3E) : Colors.grey.withValues(alpha: 0.2)),
        ),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(color: Colors.black, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      ),
    ).animate().scale(delay: 100.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: GENERATING PLAN (LOADING)
// ---------------------------------------------------------------------------

class GeneratingPlanScreen extends StatefulWidget {
  const GeneratingPlanScreen({super.key});

  @override
  State<GeneratingPlanScreen> createState() => _GeneratingPlanScreenState();
}

class _GeneratingPlanScreenState extends State<GeneratingPlanScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MealDetailScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              width: 80,
              height: 80,
              child: CircularProgressIndicator(
                strokeWidth: 8,
                color: Color(0xFFD0FD3E),
              ),
            ).animate().rotate(duration: 2.seconds),
            const SizedBox(height: 32),
            Text(
              "Creating Your Plan...",
              style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
            ).animate().fadeIn().shimmer(),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: MEAL DETAIL
// ---------------------------------------------------------------------------

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 380,
            child: Image.network(
              "https://images.unsplash.com/photo-1525351484163-7529414344d8?q=80&w=800",
              fit: BoxFit.cover,
            ),
          ).animate().fadeIn(duration: 600.ms),
          Positioned.fill(
            top: 340,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Avocado Egg Toast", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                        const Icon(Icons.bookmark_border, color: Colors.black),
                      ],
                    ).animate().fadeIn(delay: 200.ms),
                    const Text("15 Mins • 150 kcal • High Protein", style: TextStyle(color: Colors.grey, fontSize: 13)),
                    const SizedBox(height: 24),
                    Text("Description", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    const Text(
                      "A perfect post-workout meal providing healthy fats, high fiber, and lean protein to aid recovery.",
                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ).animate().fadeIn(delay: 400.ms),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: _actionBtn(context, "Schedule Meal", const Color(0xFFD0FD3E), () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const MealSchedulerScreen()));
                          }),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _actionBtn(context, "Ingredients", Colors.black, () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const GroceryListScreen()));
                          }, isDark: true),
                        ),
                      ],
                    ).animate().slideY(begin: 0.5),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(icon: const Icon(Icons.chevron_left, color: Colors.black), onPressed: () => Navigator.pop(context)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionBtn(BuildContext context, String label, Color bg, VoidCallback tap, {bool isDark = false}) {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: tap,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: isDark ? Colors.white : Colors.black,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: NUTRITION STATS (Analytics)
// ---------------------------------------------------------------------------

class NutritionStatsScreen extends StatelessWidget {
  const NutritionStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Analysis", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(20),
                height: 250,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Daily Intake (kcal)", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    Expanded(
                      child: BarChart(
                        BarChartData(
                          gridData: const FlGridData(show: false),
                          titlesData: const FlTitlesData(show: false),
                          borderData: FlBorderData(show: false),
                          barGroups: List.generate(7, (i) => BarChartGroupData(
                            x: i,
                            barRods: [BarChartRodData(toY: (i + 1) * 200, color: const Color(0xFFD0FD3E), width: 15)],
                          )),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn().scale(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 7),
                child: Text("Macronutrients", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              _macroRow("Protein", "120g / 150g", Colors.blue, 0.8),
              _macroRow("Carbs", "200g / 300g", Colors.orange, 0.6),
              _macroRow("Fats", "45g / 70g", Colors.purple, 0.65),
            ],
          ),
        ),
      ),
    );
  }

  Widget _macroRow(String label, String value, Color color, double progress) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(value, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: color.withValues(alpha: 0.1),
            color: color,
            minHeight: 8,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: MEAL SCHEDULER
// ---------------------------------------------------------------------------

class MealSchedulerScreen extends StatelessWidget {
  const MealSchedulerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MealPlanItem> schedule = [
      MealPlanItem(day: "MON", mealName: "Egg Avocado Toast", type: MealType.breakfast, calories: "150 kcal"),
      MealPlanItem(day: "TUE", mealName: "Quinoa Salad", type: MealType.lunch, calories: "320 kcal"),
      MealPlanItem(day: "WED", mealName: "Baked Salmon", type: MealType.dinner, calories: "450 kcal"),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Meal Calendar", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView.builder(
          itemCount: schedule.length,
          itemBuilder: (context, index) {
            final item = schedule[index];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(color: const Color(0xFFD0FD3E).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
                    alignment: Alignment.center,
                    child: Text(item.day, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.mealName, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(item.type.name.toUpperCase(), style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  Text(item.calories, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 12)),
                ],
              ),
            ).animate().fadeIn(delay: (index * 150).ms).slideX();
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: GROCERY LIST
// ---------------------------------------------------------------------------

class GroceryListScreen extends StatelessWidget {
  const GroceryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> ingredients = ["Avocados", "Wholemeal Bread", "Organic Eggs", "Lemon", "Salmon Fillets", "Quinoa"];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Shopping List", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: ingredients.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_box_outline_blank, color: Colors.grey),
                        const SizedBox(width: 16),
                        Text(ingredients[index], style: const TextStyle(fontWeight: FontWeight.w500)),
                        const Spacer(),
                        const Text("qty: 1", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ).animate().fadeIn(delay: (index * 100).ms);
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.all(7),
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text("Finish Planning"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}