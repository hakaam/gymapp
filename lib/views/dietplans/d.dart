import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS & ENUMS
// ---------------------------------------------------------------------------

enum MealType { breakfast, lunch, dinner }

class DietItem {
  final String title;
  final String imageUrl;
  final String calories;
  final String protein;
  final String carbs;
  final String fats;
  final List<String> ingredients;

  DietItem({
    required this.title,
    required this.imageUrl,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.ingredients,
  });
}

const String kUserProfileImage = "https://randomuser.me/api/portraits/men/11.jpg";

// ---------------------------------------------------------------------------
// SCREEN 1: DIET PLAN GRID
// ---------------------------------------------------------------------------

class DietPlanScreenmmmmm extends StatefulWidget {
  const DietPlanScreenmmmmm({super.key});

  @override
  State<DietPlanScreenmmmmm> createState() => DietPlanScreenmmmmmState();
}

class DietPlanScreenmmmmmState extends State<DietPlanScreenmmmmm> {
  MealType selectedMeal = MealType.breakfast;

  final List<DietItem> dietItems = [
    DietItem(
      title: "Oatmeal Berry",
      imageUrl: "https://images.unsplash.com/photo-1517673400267-0251440c45dc?q=80&w=500",
      calories: "320",
      protein: "12g",
      carbs: "45g",
      fats: "8g",
      ingredients: ["Rolled Oats", "Blueberries", "Honey", "Almond Milk"],
    ),
    DietItem(
      title: "Protein Waffles",
      imageUrl: "https://images.unsplash.com/photo-1562376552-0d160a2f238d?q=80&w=500",
      calories: "450",
      protein: "25g",
      carbs: "30g",
      fats: "12g",
      ingredients: ["Whey Protein", "Eggs", "Oat Flour", "Strawberries"],
    ),
    DietItem(
      title: "Fruit Mix Salad",
      imageUrl: "https://images.unsplash.com/photo-1519996529931-28324d5a630e?q=80&w=500",
      calories: "180",
      protein: "4g",
      carbs: "38g",
      fats: "1g",
      ingredients: ["Apple", "Banana", "Grapes", "Orange Juice"],
    ),
    DietItem(
      title: "Avocado Toast",
      imageUrl: "https://images.unsplash.com/photo-1525351484163-7529414344d8?q=80&w=500",
      calories: "290",
      protein: "9g",
      carbs: "22g",
      fats: "18g",
      ingredients: ["Whole Grain Bread", "Ripe Avocado", "Poached Egg", "Chili Flakes"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: const FaIcon(FontAwesomeIcons.chevronLeft, size: 20, color: Colors.black),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          "Diet Plan",
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const NutritionAnalysisScreen())),
            icon: const FaIcon(FontAwesomeIcons.chartSimple, size: 20, color: Colors.black),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  _buildTabItem("Breakfast", MealType.breakfast),
                  _buildTabItem("Lunch", MealType.lunch),
                  _buildTabItem("Dinner", MealType.dinner),
                ],
              ),
            ).animate().fadeIn().slideY(begin: 0.1),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 0,
                  mainAxisSpacing: 0,
                  childAspectRatio: 0.8,
                ),
                itemCount: dietItems.length,
                itemBuilder: (context, index) {
                  return _buildDietCard(dietItems[index], index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem(String title, MealType type) {
    bool isSelected = selectedMeal == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedMeal = type),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFAFF00) : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ),
      ),
    );
  }

  Widget _buildDietCard(DietItem item, int index) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => RecipeDetailScreen(item: item))),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                child: Image.network(item.imageUrl, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    "${item.calories} kcal",
                    style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(delay: (index * 100).ms).scale(),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: RECIPE DETAILS
// ---------------------------------------------------------------------------

class RecipeDetailScreen extends StatelessWidget {
  final DietItem item;
  const RecipeDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 350,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: NetworkImage(item.imageUrl), fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.title, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                      const FaIcon(FontAwesomeIcons.heart, color: Colors.red, size: 20),
                    ],
                  ).animate().fadeIn().slideX(),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildMacro(item.calories, "Kcal", Colors.orange),
                      _buildMacro(item.protein, "Prot", Colors.blue),
                      _buildMacro(item.carbs, "Carb", Colors.green),
                      _buildMacro(item.fats, "Fat", Colors.purple),
                    ],
                  ).animate().fadeIn(delay: 200.ms),
                  const SizedBox(height: 30),
                  Text("Ingredients", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...item.ingredients.map((ing) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                    ),
                    child: Row(
                      children: [
                        const FaIcon(FontAwesomeIcons.check, size: 14, color: Colors.green),
                        const SizedBox(width: 12),
                        Text(ing, style: GoogleFonts.poppins(fontSize: 14)),
                      ],
                    ),
                  ).animate().fadeIn(delay: 300.ms).slideX()),
                  const SizedBox(height: 30),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () {},
                      child: Text("Add to Daily Plan", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMacro(String value, String label, Color color) {
    return Container(
      width: 75,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: color)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: NUTRITION ANALYSIS (Charts)
// ---------------------------------------------------------------------------

class NutritionAnalysisScreen extends StatelessWidget {
  const NutritionAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Analysis", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Calorie Intake Split", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold))
                .animate()
                .fadeIn(),
            Container(
              height: 220,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: PieChart(
                PieChartData(
                  sectionsSpace: 4,
                  centerSpaceRadius: 50,
                  sections: [
                    PieChartSectionData(color: Colors.blue, value: 40, title: '40%', radius: 20, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    PieChartSectionData(color: Colors.green, value: 30, title: '30%', radius: 20, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    PieChartSectionData(color: Colors.orange, value: 30, title: '30%', radius: 20, titleStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ).animate().scale(),
            const SizedBox(height: 20),
            Text("Weekly Protein Summary", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            Container(
              height: 200,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: BarChart(
                BarChartData(
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 8, color: Colors.blue, width: 15)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 12, color: Colors.blue, width: 15)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 5, color: Colors.blue, width: 15)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 10, color: Colors.blue, width: 15)]),
                    BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 15, color: Colors.blue, width: 15)]),
                  ],
                ),
              ),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 20),
            _buildStatusTile("Daily Target", "2,400 kcal", Icons.track_changes, Colors.red),
            _buildStatusTile("Water Intake", "2.4 / 3.0 L", Icons.water_drop, Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusTile(String title, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}