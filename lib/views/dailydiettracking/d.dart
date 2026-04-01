import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS & ENUMS
// ---------------------------------------------------------------------------

enum MealTime { breakfast, lunch, dinner, snack }

class FoodItem {
  final String name;
  final String calories;
  final String servingSize;
  final String imageUrl;
  final double protein;
  final double carbs;
  final double fat;

  FoodItem({
    required this.name,
    required this.calories,
    required this.servingSize,
    required this.imageUrl,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

class DailyStat {
  final String label;
  final String value;
  final double progress;
  final Color color;

  DailyStat({
    required this.label,
    required this.value,
    required this.progress,
    required this.color,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: DIET DASHBOARD
// ---------------------------------------------------------------------------

class DietDashboardScreen extends StatelessWidget {
  const DietDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy Data
    final List<DailyStat> nutrients = [
      DailyStat(label: "Protein", value: "110g", progress: 0.7, color: const Color(0xFF9D65FF)),
      DailyStat(label: "Carbs", value: "150g", progress: 0.5, color: const Color(0xFFD0FD3E)),
      DailyStat(label: "Fat", value: "60g", progress: 0.8, color: Colors.orangeAccent),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          "Nutrition",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.calendarDay, size: 18, color: Colors.black),
            onPressed: () {},
          ),
          const Padding(
            padding: EdgeInsets.only(right: 14.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(7.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Calories Circular Chart Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  SizedBox(
                    height: 120,
                    width: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            sectionsSpace: 0,
                            centerSpaceRadius: 45,
                            startDegreeOffset: 270,
                            sections: [
                              PieChartSectionData(
                                color: const Color(0xFFD0FD3E),
                                value: 1450,
                                radius: 12,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                color: const Color(0xFFF0F0F0),
                                value: 550,
                                radius: 12,
                                showTitle: false,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "1450",
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              "kcal left",
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Daily Target",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "You have consumed 75% of your daily calorie goal.",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD0FD3E),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Update Goal",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fadeIn(),

            const SizedBox(height: 3),

            // 2. Nutrients Row
            Row(
              children: nutrients.map((stat) {
                return Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stat.label,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          stat.value,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: stat.progress,
                          backgroundColor: Colors.grey.withValues(alpha: 0.1),
                          color: stat.color,
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ).animate().slideX(begin: 0.1, delay: 100.ms).fadeIn(),

            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Text(
                "Meals Today",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 5),

            // 3. Meal List
            _buildMealCard(
              context,
              "Breakfast",
              "525 kcal",
              "Recommended: 600 kcal",
              "https://images.unsplash.com/photo-1494390248081-4e521a5940db?q=80&w=400",
              MealTime.breakfast,
            ),
            _buildMealCard(
              context,
              "Lunch",
              "720 kcal",
              "Recommended: 800 kcal",
              "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=400",
              MealTime.lunch,
            ),
            _buildMealCard(
              context,
              "Snack",
              "120 kcal",
              "Recommended: 200 kcal",
              "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?q=80&w=400",
              MealTime.snack,
            ),
            _buildMealCard(
              context,
              "Dinner",
              "Not Logged",
              "Recommended: 600 kcal",
              "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=400",
              MealTime.dinner,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealCard(
      BuildContext context,
      String title,
      String cals,
      String sub,
      String imgUrl,
      MealTime mealTime,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => MealDetailScreen(mealTitle: title)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                imgUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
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
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sub,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  cals,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: const Color(0xFFD0FD3E).withValues(alpha: 1.0) == Colors.transparent
                        ? Colors.green
                        : Colors.black, // Fallback logic if needed, but styling black
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F8FA),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, size: 16, color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ).animate().fadeIn().slideX(begin: 0.1),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: MEAL DETAIL & LOGGING
// ---------------------------------------------------------------------------

class MealDetailScreen extends StatelessWidget {
  final String mealTitle;

  const MealDetailScreen({super.key, required this.mealTitle});

  @override
  Widget build(BuildContext context) {
    final List<FoodItem> foods = [
      FoodItem(
        name: "Avocado Toast",
        calories: "250 kcal",
        servingSize: "1 Slice (80g)",
        imageUrl: "https://img.freepik.com/free-vector/isolated-green-avocado-fruit-isolated_1308-126620.jpg?semt=ais_hybrid&w=740&q=80",
        protein: 10,
        carbs: 45,
        fat: 30,
      ),
      FoodItem(
        name: "Boiled Egg",
        calories: "78 kcal",
        servingSize: "1 Large",
        imageUrl: "https://static.vecteezy.com/system/resources/thumbnails/005/668/023/small/eggs-menu-food-boiled-eggs-in-a-white-plate-decorated-with-leaves-green-coriander-cut-in-half-egg-yolks-for-cooking-healthy-eating-eggs-breakfast-free-photo.JPG",
        protein: 30,
        carbs: 5,
        fat: 20,
      ),
      FoodItem(
        name: "Black Coffee",
        calories: "2 kcal",
        servingSize: "1 Cup",
        imageUrl: "https://media.istockphoto.com/id/174684628/photo/pouring-fresh-coffee.jpg?s=612x612&w=0&k=20&c=pXOkO9bhWVKA7s4JGtvz9aPMZzkF24noXPdXlMkTQ_A=",
        protein: 0,
        carbs: 1,
        fat: 0,
      ), FoodItem(
        name: "Avocado Toast",
        calories: "250 kcal",
        servingSize: "1 Slice (80g)",
        imageUrl: "https://img.freepik.com/free-vector/isolated-green-avocado-fruit-isolated_1308-126620.jpg?semt=ais_hybrid&w=740&q=80",
        protein: 10,
        carbs: 45,
        fat: 30,
      ),
      FoodItem(
        name: "Boiled Egg",
        calories: "78 kcal",
        servingSize: "1 Large",
        imageUrl: "https://static.vecteezy.com/system/resources/thumbnails/005/668/023/small/eggs-menu-food-boiled-eggs-in-a-white-plate-decorated-with-leaves-green-coriander-cut-in-half-egg-yolks-for-cooking-healthy-eating-eggs-breakfast-free-photo.JPG",
        protein: 30,
        carbs: 5,
        fat: 20,
      ),
      FoodItem(
        name: "Black Coffee",
        calories: "2 kcal",
        servingSize: "1 Cup",
        imageUrl: "https://media.istockphoto.com/id/174684628/photo/pouring-fresh-coffee.jpg?s=612x612&w=0&k=20&c=pXOkO9bhWVKA7s4JGtvz9aPMZzkF24noXPdXlMkTQ_A=",
        protein: 0,
        carbs: 1,
        fat: 0,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          mealTitle,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Summary Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 21, vertical: 3), // 7+14 spacing fix
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Total Calories",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "330 kcal",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD0FD3E),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "Add Food",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ).animate().scale(delay: 200.ms),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 7),
                    child: Text(
                      "Logged Items",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...foods.map((food) => _buildFoodItem(context, food)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItem(BuildContext context, FoodItem food) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FoodNutritionScreen(food: food),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                food.imageUrl,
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
                    food.name,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    food.servingSize,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  food.calories,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey),
              ],
            ),
          ],
        ),
      ).animate().fadeIn().slideX(),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: FOOD NUTRITION DETAILS
// ---------------------------------------------------------------------------

class FoodNutritionScreen extends StatelessWidget {
  final FoodItem food;

  const FoodNutritionScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Details",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.heart, size: 18, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Image Card
            Container(
              height: 250,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                image: DecorationImage(
                  image: NetworkImage(food.imageUrl),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
            ).animate().scale(),

            const SizedBox(height: 20),

            // Header Info
            Text(
              food.name,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "${food.calories} • ${food.servingSize}",
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            // Chart Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 15,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    "Macronutrients",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 150,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _makeBarGroup(0, food.protein, const Color(0xFF9D65FF)),
                          _makeBarGroup(1, food.carbs, const Color(0xFFD0FD3E)),
                          _makeBarGroup(2, food.fat, Colors.orangeAccent),
                        ],
                        alignment: BarChartAlignment.spaceAround,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _legendItem("Protein", const Color(0xFF9D65FF), "${food.protein}g"),
                      _legendItem("Carbs", const Color(0xFFD0FD3E), "${food.carbs}g"),
                      _legendItem("Fat", Colors.orangeAccent, "${food.fat}g"),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.2),

            const SizedBox(height: 10),

            // Ingredients / Description (Dummy)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Description",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "A delicious and nutritious option packed with essential vitamins and minerals to fuel your workout and recovery.",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 20,
          borderRadius: BorderRadius.circular(6),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 60, // Max scale
            color: Colors.grey.withValues(alpha: 0.1),
          ),
        ),
      ],
    );
  }

  Widget _legendItem(String label, Color color, String value) {
    return Column(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}