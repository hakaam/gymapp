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

const Color kPrimaryGreen = Color(0xFF4CAF50);
const Color kPrimaryOrange = Colors.orange;
const Color kPrimaryBlue = Colors.blue;
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);
const Color kLimeAccent = Color(0xFFC6FF00);

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum DietType { mediterranean, keto, vegan }
enum MealTime { breakfast, lunch, dinner, snack }

// ---------------------------------------------------------------------------
// SCREEN 1: MY DIARY DASHBOARD
// ---------------------------------------------------------------------------

class MyDiaryScreen extends StatefulWidget {
  const MyDiaryScreen({super.key});

  @override
  State<MyDiaryScreen> createState() => MyDiaryScreenState();
}

class MyDiaryScreenState extends State<MyDiaryScreen> {
  DietType selectedDiet = DietType.mediterranean;
  int streak = 21;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButton(),
              Text(
                "My Diary",
                style: GoogleFonts.poppins(
                  color: kTextBlack,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
              _buildProfileActions(),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDateSelector(),
            const SizedBox(height: 1),
            _buildDietSummaryCard(),
            const SizedBox(height: 2),
            _buildBreakfastSection(),
            const SizedBox(height: 3),
            _buildLunchSection(),
            const SizedBox(height: 24),
            _buildSnackSection(),
            const SizedBox(height: 20),
            _buildNavigationButtons(context),
          ],
        ),
      ),
    );
  }


  Widget _buildProfileActions() {
    return Row(
      children: [
        const Icon(FontAwesomeIcons.bell, color: kTextGrey, size: 20)
            .animate()
            .shake(delay: 1.seconds),
        const SizedBox(width: 15),
        const CircleAvatar(
          radius: 18,
          backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
        ).animate().scale(delay: 200.ms),
      ],
    );
  }

  Widget _buildDateSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: kCardWhite,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
                    blurRadius: 5
                )
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.local_fire_department, color: kPrimaryOrange, size: 16),
                const SizedBox(width: 4),
                Text(
                  "$streak Strikes",
                  style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                borderRadius: BorderRadius.circular(25),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: kLimeAccent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                          "Wed",
                          style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: kTextBlack)
                      ),
                    ),
                    Text(
                        "Time to workout",
                        style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey)
                    ),
                    _dateItem("18", "Thu"),
                    _dateItem("19", "Fri"),
                    _dateItem("20", "Sat"),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideX();
  }

  Widget _dateItem(String date, String day) {
    return Column(
      children: [
        Text(
            date,
            style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: kTextBlack)
        ),
        Text(
            day,
            style: GoogleFonts.poppins(fontSize: 8, color: kTextGrey)
        ),
      ],
    );
  }

  Widget _buildDietSummaryCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _dietTypeChip("Mediterranean", DietType.mediterranean),
                      const SizedBox(width: 8),
                      _dietTypeChip("Keto", DietType.keto),
                      const SizedBox(width: 8),
                      _dietTypeChip("Vegan", DietType.vegan),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                      "Details",
                      style: GoogleFonts.poppins(fontSize: 12, color: kPrimaryBlue, fontWeight: FontWeight.w600)
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    _statRow("Eaten", "2,200", Colors.green, Icons.coffee),
                    const SizedBox(height: 20),
                    _statRow("Burned", "220", kPrimaryOrange, Icons.local_fire_department),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 100,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          sectionsSpace: 0,
                          centerSpaceRadius: 35,
                          startDegreeOffset: 270,
                          sections: [
                            PieChartSectionData(
                                color: kPrimaryOrange,
                                value: 65,
                                radius: 10,
                                showTitle: false
                            ),
                            PieChartSectionData(
                                color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                                value: 35,
                                radius: 10,
                                showTitle: false
                            ),
                          ],
                        ),
                      ).animate().rotate(duration: 800.ms),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "65%",
                            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          Text(
                            "Progress",
                            style: GoogleFonts.poppins(fontSize: 8, color: kTextGrey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _progressBlock("Carbs", "24g left", 0.7, Colors.green),
              _progressBlock("Protein", "30g left", 0.4, Colors.yellow),
              _progressBlock("Fats", "50g left", 0.2, kPrimaryOrange),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms).scale();
  }

  Widget _dietTypeChip(String label, DietType type) {
    bool isSelected = selectedDiet == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDiet = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.transparent : kTextGrey.withAlpha(_alphaFromOpacity(0.3)),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: isSelected ? kCardWhite : kTextGrey,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _statRow(String label, String value, Color color, IconData icon) {
    return Row(
      children: [
        Container(width: 2, height: 30, color: kTextGrey.withAlpha(_alphaFromOpacity(0.2))),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                label,
                style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)
            ),
            Row(
              children: [
                Icon(icon, color: color, size: 14),
                const SizedBox(width: 4),
                Text(
                    value,
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack)
                ),
                Text(
                    " Kcal",
                    style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _progressBlock(String title, String sub, double progress, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13, color: kTextBlack)
        ),
        const SizedBox(height: 8),
        Container(
          width: 80,
          height: 4,
          decoration: BoxDecoration(
            color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
            borderRadius: BorderRadius.circular(2),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2)
              ),
            ),
          ),
        ).animate().shimmer(duration: 1.seconds),
        const SizedBox(height: 4),
        Text(
            sub,
            style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey)
        ),
      ],
    );
  }

  Widget _buildBreakfastSection() {
    return _buildMealSection(
      "Breakfast",
      "544 Kcal",
      MealTime.breakfast,
      [
        {"name": "Vegan Burrito", "calories": "480", "tags": {"C": "78g", "Fi": "32g", "P": "14g", "FA": "8g"}},
      ],
    );
  }

  Widget _buildLunchSection() {
    return _buildMealSection(
      "Lunch",
      "780 Kcal",
      MealTime.lunch,
      [
        {"name": "Grilled Chicken Salad", "calories": "520", "tags": {"C": "25g", "Fi": "15g", "P": "42g", "FA": "12g"}},
        {"name": "Quinoa Bowl", "calories": "260", "tags": {"C": "45g", "Fi": "8g", "P": "10g", "FA": "6g"}},
      ],
    );
  }

  Widget _buildSnackSection() {
    return _buildMealSection(
      "Snacks",
      "320 Kcal",
      MealTime.snack,
      [
        {"name": "Greek Yogurt", "calories": "150", "tags": {"C": "8g", "Fi": "0g", "P": "15g", "FA": "5g"}},
        {"name": "Apple", "calories": "95", "tags": {"C": "25g", "Fi": "4g", "P": "0.5g", "FA": "0.3g"}},
      ],
    );
  }

  Widget _buildMealSection(String title, String totalCalories, MealTime mealTime, List<Map<String, dynamic>> items) {
    Color mealColor = mealTime == MealTime.breakfast
        ? Colors.orange
        : mealTime == MealTime.lunch
        ? Colors.green
        : Colors.purple;

    IconData mealIcon = mealTime == MealTime.breakfast
        ? Icons.free_breakfast
        : mealTime == MealTime.lunch
        ? Icons.lunch_dining
        : Icons.fastfood;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.02)),
              blurRadius: 10
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: mealColor.withAlpha(_alphaFromOpacity(0.1)),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(mealIcon, color: mealColor, size: 18),
                  ),
                  const SizedBox(width: 8),
                  Text(
                      title,
                      style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack)
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                      totalCalories,
                      style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: kTextBlack)
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const FoodDetailScreen()),
                      );
                    },
                    child: Text(
                        "Customize",
                        style: GoogleFonts.poppins(fontSize: 12, color: kPrimaryBlue)
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 1),
          ...items.map((item) => _buildFoodItem(item)),
        ],
      ),
    ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2, end: 0);
  }

  Widget _buildFoodItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kTextGrey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              "https://images.unsplash.com/photo-1547496502-affa22d38842?q=80&w=200&auto=format&fit=crop",
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["name"],
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15, color: kTextBlack),
                ),
                Text(
                  "1 Plate Serve | ${item["calories"]} Kcal",
                  style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 4,
                  children: (item["tags"] as Map<String, String>).entries.map((entry) {
                    return _tag("${entry.key} ${entry.value}", _getTagColor(entry.key));
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getTagColor(String key) {
    switch (key) {
      case "C": return kPrimaryBlue;
      case "Fi": return Colors.green;
      case "P": return kPrimaryOrange;
      case "FA": return Colors.red;
      default: return kTextGrey;
    }
  }

  Widget _tag(String label, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 4, bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 9, color: color, fontWeight: FontWeight.bold),
      ),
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
                  MaterialPageRoute(builder: (context) => const FoodDetailScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryGreen,
                foregroundColor: kCardWhite,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Food Details",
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
                  MaterialPageRoute(builder: (context) => const WaterTrackingScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kPrimaryBlue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: kPrimaryBlue, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Water Track",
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
// SCREEN 2: FOOD DETAIL SCREEN
// ---------------------------------------------------------------------------

class FoodDetailScreen extends StatefulWidget {
  const FoodDetailScreen({super.key});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Food Details",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: kTextBlack),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFoodImage(),
            const SizedBox(height: 20),
            _buildFoodInfo(),
            const SizedBox(height: 24),
            _buildNutritionFacts(),
            const SizedBox(height: 24),
            _buildQuantitySelector(),
            const SizedBox(height: 24),
            _buildAddButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodImage() {
    return Container(
      height: 200,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage(
              "https://images.unsplash.com/photo-1547496502-affa22d38842?q=80&w=800&auto=format&fit=crop"
          ),
          fit: BoxFit.cover,
        ),
      ),
    ).animate().fadeIn(delay: 100.ms).scale();
  }

  Widget _buildFoodInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Vegan Burrito",
                      style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: kTextBlack),
                    ),
                    Text(
                      "Mediterranean Diet",
                      style: GoogleFonts.poppins(fontSize: 14, color: kPrimaryGreen),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kPrimaryGreen.withAlpha(_alphaFromOpacity(0.1)),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.restaurant, color: kPrimaryGreen),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _infoChip(Icons.timer, "20-30 min"),
              const SizedBox(width: 12),
              _infoChip(Icons.local_fire_department, "480 kcal"),
              const SizedBox(width: 12),
              _infoChip(Icons.emoji_events, "Easy"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1);
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: kTextGrey.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: kTextGrey),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 11, color: kTextBlack),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionFacts() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Nutrition Facts",
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 16),
          _nutritionRow("Calories", "480 kcal", 1.0),
          _nutritionRow("Protein", "14g", 0.35),
          _nutritionRow("Carbs", "78g", 0.65),
          _nutritionRow("Fiber", "32g", 0.8),
          _nutritionRow("Fat", "8g", 0.2),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _nutritionRow(String label, String value, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(fontSize: 14, color: kTextBlack),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
            valueColor: AlwaysStoppedAnimation<Color>(kPrimaryGreen),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Quantity",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w500, color: kTextBlack),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  if (quantity > 1) {
                    setState(() => quantity--);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.remove, size: 18),
                ),
              ),
              SizedBox(
                width: 40,
                child: Center(
                  child: Text(
                    "$quantity",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() => quantity++);
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: kPrimaryGreen.withAlpha(_alphaFromOpacity(0.1)),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, size: 18, color: kPrimaryGreen),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _buildAddButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Added ${quantity}x Vegan Burrito to your meal"),
              backgroundColor: kPrimaryGreen,
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryGreen,
          foregroundColor: kCardWhite,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          "Add to Meal",
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WATER TRACKING SCREEN
// ---------------------------------------------------------------------------

class WaterTrackingScreen extends StatefulWidget {
  const WaterTrackingScreen({super.key});

  @override
  State<WaterTrackingScreen> createState() => _WaterTrackingScreenState();
}

class _WaterTrackingScreenState extends State<WaterTrackingScreen> {
  int currentWater = 1250; // ml
  final int waterGoal = 2500;
  List<bool> glasses = List.generate(8, (index) => index < 5); // 5/8 glasses filled

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Water Tracking",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: kTextBlack),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildWaterProgressCard(),
            const SizedBox(height: 24),
            _buildWaterGlasses(),
            const SizedBox(height: 24),
            _buildWaterHistory(),
            const SizedBox(height: 20),
            _buildReminderCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildWaterProgressCard() {
    double progress = currentWater / waterGoal;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kPrimaryBlue, kPrimaryBlue.withAlpha(_alphaFromOpacity(0.7))],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Daily Water Intake",
                style: GoogleFonts.poppins(color: kCardWhite, fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "${(progress * 100).toInt()}%",
                  style: GoogleFonts.poppins(color: kCardWhite, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 150,
                width: 150,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 50,
                    sections: [
                      PieChartSectionData(
                        color: kCardWhite,
                        value: progress * 100,
                        radius: 12,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
                        value: 100 - (progress * 100),
                        radius: 12,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "$currentWater ml",
                    style: GoogleFonts.poppins(color: kCardWhite, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "of $waterGoal ml",
                    style: GoogleFonts.poppins(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).scale();
  }

  Widget _buildWaterGlasses() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quick Add",
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _glassButton(250, "Small"),
              _glassButton(500, "Medium"),
              _glassButton(750, "Large"),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            "Today's Glasses",
            style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: kTextBlack),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(8, (index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    glasses[index] = !glasses[index];
                    if (glasses[index]) {
                      currentWater += 250;
                    } else {
                      currentWater -= 250;
                    }
                  });
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: glasses[index] ? kPrimaryBlue : kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.water_drop,
                    color: glasses[index] ? kCardWhite : kTextGrey,
                    size: 20,
                  ),
                ),
              ).animate().scale(delay: (index * 50).ms);
            }),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _glassButton(int ml, String label) {
    return GestureDetector(
      onTap: () {
        setState(() {
          currentWater += ml;
          if (currentWater > waterGoal) currentWater = waterGoal;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Added $ml ml of water"),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: kPrimaryBlue.withAlpha(_alphaFromOpacity(0.1)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            const Icon(Icons.water_drop, color: kPrimaryBlue),
            Text(
              label,
              style: GoogleFonts.poppins(fontSize: 12, color: kPrimaryBlue, fontWeight: FontWeight.w600),
            ),
            Text(
              "$ml ml",
              style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaterHistory() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Weekly History",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Text("Last 7 days", style: TextStyle(fontSize: 11)),
                    Icon(Icons.arrow_drop_down, size: 16),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 7,
              itemBuilder: (context, index) {
                int value = [1800, 2100, 1950, 2300, 2000, 2500, 1250][index];
                double height = (value / 2500) * 80;
                String day = ["M", "T", "W", "T", "F", "S", "S"][index];

                return Container(
                  width: 40,
                  margin: const EdgeInsets.only(right: 12),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          height: height,
                          width: 30,
                          decoration: BoxDecoration(
                            color: index == 6 ? kPrimaryBlue : kPrimaryBlue.withAlpha(_alphaFromOpacity(0.3)),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          day,
                          style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildReminderCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kPrimaryBlue.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPrimaryBlue,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.alarm, color: kCardWhite, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Next Reminder",
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: kTextBlack),
                ),
                Text(
                  "In 2 hours • 500 ml left",
                  style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          Switch(
            value: true,
            onChanged: (value) {},
            activeThumbColor: kPrimaryBlue,
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1);
  }
}