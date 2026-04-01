import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for opacity as requested
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enums with requested naming convention
enum MealStatus { pending, completed }

// ---------------------------------------------------------------------------
// SCREEN 1: MEAL PLANNER
// ---------------------------------------------------------------------------

class MealPlannerScreen extends StatelessWidget {
  const MealPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color _ = Color(0xFF92A3FD);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Icon(Icons.chevron_left, color: Colors.black).animate().fadeIn().scale(),
        title: Text(
          "Meal Planner",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          Icon(Icons.more_horiz, color: Colors.black).animate().fadeIn(delay: 300.ms),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNutritionChart().animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: 8),
            _buildScheduleBanner(context).animate().fadeIn(delay: 500.ms),
            const SizedBox(height: 8),
            _buildSectionHeader("Today Meals", "Breakfast"),
            _buildMealItem("Salmon Nigiri", "Today | 7am", "https://cdn-icons-png.flaticon.com/512/2253/2253904.png"),
            _buildMealItem("Lowfat Milk", "Today | 8am", "https://cdn-icons-png.flaticon.com/512/3063/3063816.png"),
            const SizedBox(height: 8),
            _buildSectionHeader("Find Something to Eat", ""),
            _buildFindSomethingToEat(context),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionChart() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Meal Nutritions", style: TextStyle(fontWeight: FontWeight.bold)),
              _buildDropdown("Weekly"),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                titlesData: FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [FlSpot(0, 1), FlSpot(1, 1.5), FlSpot(2, 1.2), FlSpot(3, 1.8), FlSpot(4, 1.5), FlSpot(5, 2)],
                    isCurved: true,
                    color: Color(0xFFC58BF2),
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                  ),
                  LineChartBarData(
                    spots: [FlSpot(0, 0.5), FlSpot(1, 1), FlSpot(2, 0.8), FlSpot(3, 1.2), FlSpot(4, 1), FlSpot(5, 1.5)],
                    isCurved: true,
                    color: Color(0xFF92A3FD),
                    barWidth: 3,
                    dotData: FlDotData(show: false),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleBanner(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF92A3FD).withAlpha(_alphaFromOpacity(0.2)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("Daily Meal Schedule", style: TextStyle(fontWeight: FontWeight.w600)),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BreakfastCategoryScreen())),
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF92A3FD),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            ),
            child: Text("Check", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildMealItem(String title, String time, String icon) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.02)), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Image.network(icon, width: 40, height: 40),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(time, style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          FaIcon(FontAwesomeIcons.bell, size: 16, color: Colors.grey.withAlpha(_alphaFromOpacity(0.5))),
        ],
      ),
    ).animate().fadeIn().slideX();
  }

  Widget _buildFindSomethingToEat(BuildContext context) {
    return Row(
      children: [
        _buildFoodCard("Breakfast", "120+ Foods", Color(0xFFE0F7FA), "https://cdn-icons-png.flaticon.com/512/887/887396.png"),
        const SizedBox(width: 12),
        _buildFoodCard("Lunch", "130+ Foods", Color(0xFFF3E5F5), "https://cdn-icons-png.flaticon.com/512/1046/1046751.png"),
      ],
    );
  }

  Widget _buildFoodCard(String title, String count, Color color, String img) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24)),
        child: Column(
          children: [
            Image.network(img, width: 60, height: 60),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(count, style: TextStyle(fontSize: 10, color: Colors.grey)),
            const SizedBox(height: 10),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
              child: Text("Select", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    ).animate().scale();
  }

  Widget _buildSectionHeader(String title, String filter) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        if (filter.isNotEmpty) _buildDropdown(filter),
      ],
    ).animate().fadeIn();
  }

  Widget _buildDropdown(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Color(0xFF92A3FD),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Text(text, style: TextStyle(color: Colors.white, fontSize: 12)),
          Icon(Icons.arrow_drop_down, color: Colors.white, size: 18),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: BREAKFAST CATEGORY
// ---------------------------------------------------------------------------

class BreakfastCategoryScreen extends StatelessWidget {
  const BreakfastCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Breakfast", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [Icon(Icons.more_horiz, color: Colors.black), SizedBox(width: 16)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar().animate().fadeIn(),
            const SizedBox(height: 8),
            _buildCategorySection(),
            const SizedBox(height: 10),
            Text("Recommendation for Diet", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            _buildRecommendationRow(context),
            const SizedBox(height: 10),
            Text("Popular", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            _buildPopularItem("Blueberry Pancake", "Medium | 30mins | 230kCal", "https://images.unsplash.com/photo-1528207776546-365bb710ee93?q=80&w=200"),
            _buildPopularItem("Salmon Nigiri", "Medium | 20mins | 120kCal", "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?q=80&w=400"),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: Colors.grey),
          hintText: "Search Pancake",
          border: InputBorder.none,
          suffixIcon: Icon(Icons.tune, color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildCategorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Category", style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _catItem("Salad", Color(0xFFE0F7FA), FontAwesomeIcons.leaf),
              _catItem("Cake", Color(0xFFF3E5F5), FontAwesomeIcons.cakeCandles),
              _catItem("Pie", Color(0xFFE0F2F1), FontAwesomeIcons.cookie),
              _catItem("Smoothie", Color(0xFFFFF3E0), FontAwesomeIcons.glassWater),
            ],
          ),
        ),
      ],
    );
  }

  Widget _catItem(String title, Color color, IconData icon) {
    return Container(
      margin: EdgeInsets.only(right: 12),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          FaIcon(icon, color: Colors.black.withAlpha(_alphaFromOpacity(0.6))),
          const SizedBox(height: 8),
          Text(title, style: TextStyle(fontSize: 12)),
        ],
      ),
    ).animate().scale();
  }

  Widget _buildRecommendationRow(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _recCard(context, "Honey Pancake", "Easy | 30mins | 180kCal", Color(0xFF92A3FD).withAlpha(_alphaFromOpacity(0.2)), "https://images.unsplash.com/photo-1528207776546-365bb710ee93?q=80&w=400"),
          _recCard(context, "Canai Bread", "Easy | 20mins | 230kCal", Color(0xFFC58BF2).withAlpha(_alphaFromOpacity(0.2)), "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?q=80&w=400"),
        ],
      ),
    );
  }

  Widget _recCard(BuildContext context, String title, String sub, Color color, String img) {
    return Container(
      width: 180,
      margin: EdgeInsets.only(right: 16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(15), child: Image.network(img, height: 100, fit: BoxFit.cover)),
          const SizedBox(height: 12),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(sub, style: TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MealDetailsScreen())),
            style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF92A3FD), shape: StadiumBorder()),
            child: Text("View", style: TextStyle(color: Colors.white, fontSize: 12)),
          ),
        ],
      ),
    ).animate().slideX();
  }

  Widget _buildPopularItem(String title, String sub, String img) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.02)), blurRadius: 5)],
      ),
      child: Row(
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(img, width: 50, height: 50, fit: BoxFit.cover)),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
              Text(sub, style: TextStyle(color: Colors.grey, fontSize: 11)),
            ],
          ),
          const Spacer(),
          Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    ).animate().fadeIn().slideY();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: MEAL DETAILS
// ---------------------------------------------------------------------------

class MealDetailsScreen extends StatelessWidget {
  const MealDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF92A3FD);

    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient at top
          Container(
            height: 400,
            decoration: BoxDecoration(gradient: LinearGradient(colors: [primaryPurple, primaryPurple.withAlpha(_alphaFromOpacity(0.5))])),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 60),
                // Hero Image
                Center(
                  child: Image.network(
                    "https://images.unsplash.com/photo-1528207776546-365bb710ee93?q=80&w=800",
                    height: 250,
                    width: 250,
                    fit: BoxFit.cover,
                  ).animate().scale(duration: 600.ms),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Blueberry Pancake", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              Text("by Arash Ranjbaran Qadikoloei", style: TextStyle(color: Color(0xFF92A3FD), fontSize: 12)),
                            ],
                          ),
                          Icon(Icons.favorite, color: Colors.red).animate().shake(),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text("Nutrition", style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _nutriBadge(FontAwesomeIcons.fire, "180kCal", Color(0xFF92A3FD)),
                          _nutriBadge(FontAwesomeIcons.egg, "30g fats", Color(0xFFC58BF2)),
                          _nutriBadge(FontAwesomeIcons.wheatAwn, "20g proteins", Color(0xFF92A3FD)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Text("Descriptions", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        "Pancakes are some people's favorite breakfast, who doesn't like pancakes? Especially with the real honey splash on top... Read More",
                        style: TextStyle(color: Colors.grey, height: 1.5),
                      ).animate().fadeIn(delay: 400.ms),
                      const SizedBox(height: 24),
                      Text("Ingredients That You Will Need", style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      _buildIngredientsRow(),
                      const SizedBox(height: 24),
                      Text("Step by Step", style: TextStyle(fontWeight: FontWeight.bold)),
                      _buildSteps(),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => MealScheduleScreen())),
                          style: ElevatedButton.styleFrom(backgroundColor: primaryPurple, shape: StadiumBorder()),
                          child: Text("Add to Breakfast Meal", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ).animate().scale(delay: 500.ms),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // AppBar Buttons
          Positioned(
            top: 40,
            left: 20,
            child: _circBtn(Icons.chevron_left, () => Navigator.pop(context)),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: _circBtn(Icons.more_horiz, () {}),
          ),
        ],
      ),
    );
  }

  Widget _nutriBadge(IconData icon, String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: color.withAlpha(_alphaFromOpacity(0.1)), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          FaIcon(icon, size: 14, color: color),
          const SizedBox(width: 8),
          Text(text, style: TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildIngredientsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _ingItem("Wheat Flour", "100gr", FontAwesomeIcons.wheatAwn),
          _ingItem("Sugar", "3 tbsp", FontAwesomeIcons.spoon),
          _ingItem("Baking Soda", "2 tsp", FontAwesomeIcons.bottleWater),
          _ingItem("Eggs", "2 items", FontAwesomeIcons.egg),
        ],
      ),
    );
  }

  Widget _ingItem(String name, String qty, IconData icon) {
    return Container(
      margin: EdgeInsets.only(right: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          FaIcon(icon, size: 24, color: Colors.black.withAlpha(_alphaFromOpacity(0.5))),
          const SizedBox(height: 8),
          Text(name, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          Text(qty, style: TextStyle(fontSize: 9, color: Colors.grey)),
        ],
      ),
    ).animate().scale();
  }

  Widget _buildSteps() {
    final steps = ["Prepare all of the ingredients that needed", "Mix flour, sugar, salt, and baking powder", "In a separate place, mix the eggs and liquid milk", "Cook on low heat until golden"];
    return Column(
      children: List.generate(steps.length, (i) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("0${i + 1}", style: TextStyle(color: Color(0xFFC58BF2), fontWeight: FontWeight.bold)),
            const SizedBox(width: 16),
            Expanded(child: Text(steps[i], style: TextStyle(color: Colors.grey, fontSize: 13))),
          ],
        ),
      )),
    );
  }

  Widget _circBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: MEAL SCHEDULE
// ---------------------------------------------------------------------------

class MealScheduleScreen extends StatelessWidget {
  const MealScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(icon: Icon(Icons.chevron_left, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Text("Meal Schedule", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [Icon(Icons.more_horiz, color: Colors.black), SizedBox(width: 16)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCalendarHeader().animate().fadeIn(),
            const SizedBox(height: 24),
            _buildMealTimelineSection("Breakfast", [
              {"title": "Honey Pancake", "time": "07:00am", "img": "https://cdn-icons-png.flaticon.com/512/887/887396.png"},
              {"title": "Coffee", "time": "07:30am", "img": "https://cdn-icons-png.flaticon.com/512/3127/3127450.png"},
            ]),
            _buildMealTimelineSection("Lunch", [
              {"title": "Chicken Steak", "time": "01:00pm", "img": "https://cdn-icons-png.flaticon.com/512/1046/1046751.png"},
            ]),
            const SizedBox(height: 24),
            Text("Today Meal Nutritions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            _buildNutriProgress("Calories", 0.7, Colors.orange),
            _buildNutriProgress("Proteins", 0.4, Colors.purple),
            _buildNutriProgress("Fats", 0.8, Colors.blue),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Color(0xFFC58BF2),
        child: Icon(Icons.add, color: Colors.white),
      ).animate().scale(),
    );
  }

  Widget _buildCalendarHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.chevron_left, color: Colors.grey),
        Text("May 2022", style: TextStyle(fontWeight: FontWeight.bold)),
        Icon(Icons.chevron_right, color: Colors.grey),
      ],
    );
  }

  Widget _buildMealTimelineSection(String mealName, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(mealName, style: TextStyle(fontWeight: FontWeight.bold)),
              Text("${items.length} meals | 230 calories", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ),
        ...items.map((item) => Container(
          margin: EdgeInsets.symmetric(vertical: 4),
          padding: EdgeInsets.all(9),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
          child: Row(
            children: [
              Image.network(item['img']!, width: 40, height: 40),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['title']!, style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(item['time']!, style: TextStyle(color: Colors.grey, fontSize: 11)),
                ],
              ),
              const Spacer(),
              Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ).animate().fadeIn().slideX()),
      ],
    );
  }

  Widget _buildNutriProgress(String label, double val, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: TextStyle(fontSize: 12)),
              Text("${(val * 500).toInt()} kcal", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: val,
            backgroundColor: color.withAlpha(_alphaFromOpacity(0.1)),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 10,
            borderRadius: BorderRadius.circular(10),
          ).animate().shimmer(),
        ],
      ),
    );
  }
}