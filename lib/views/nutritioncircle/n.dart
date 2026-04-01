import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).round();

// Enums with requested naming convention
enum NutritionPeriod { today, week, month, threeMonths, sixMonths }

// Food item model
class FoodItem {
  final String name;
  final int calories;
  final String mealType;
  final String description;
  final String imageUrl;
  final DateTime expiryDate;
  final int quantity;

  FoodItem({
    required this.name,
    required this.calories,
    required this.mealType,
    required this.description,
    required this.imageUrl,
    required this.expiryDate,
    this.quantity = 1,
  });
}

// Recipe model
class Recipe {
  final String name;
  final String description;
  final int calories;
  final int prepTime;
  final String imageUrl;
  final List<String> ingredients;

  Recipe({
    required this.name,
    required this.description,
    required this.calories,
    required this.prepTime,
    required this.imageUrl,
    required this.ingredients,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: NUTRITION CIRCLE SCREEN
// ---------------------------------------------------------------------------

class NutritionCircleScreen extends StatefulWidget {
  const NutritionCircleScreen({super.key});

  @override
  State<NutritionCircleScreen> createState() => NutritionCircleScreenState();
}

class NutritionCircleScreenState extends State<NutritionCircleScreen> {
  NutritionPeriod selectedPeriod = NutritionPeriod.today;
  bool isChartView = true;

  final List<FoodItem> meals = [
    FoodItem(
      name: 'Toast with fried eggs',
      calories: 324,
      mealType: 'Breakfast',
      description: 'Toast with fried eggs, bacon',
      imageUrl: 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=500',
      expiryDate: DateTime.now().add(const Duration(days: 3)),
    ),
    FoodItem(
      name: 'Backed fish',
      calories: 450,
      mealType: 'Lunch',
      description: 'Backed fish with green vegetables',
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500',
      expiryDate: DateTime.now().add(const Duration(days: 2)),
    ),
    FoodItem(
      name: 'Oat donuts',
      calories: 180,
      mealType: 'Snack',
      description: 'Oat donuts with honey',
      imageUrl: 'https://images.unsplash.com/photo-1541014741259-df549fa9ba6f?w=500',
      expiryDate: DateTime.now().add(const Duration(days: 5)),
    ),
  ];

  final List<Recipe> recipes = [
    Recipe(
      name: 'Healthy Breakfast Bowl',
      description: 'Start your day with this nutritious bowl',
      calories: 350,
      prepTime: 15,
      imageUrl: 'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?w=500',
      ingredients: ['Oats', 'Berries', 'Honey', 'Yogurt'],
    ),
    Recipe(
      name: 'Grilled Salmon',
      description: 'Perfectly grilled salmon with veggies',
      calories: 450,
      prepTime: 25,
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500',
      ingredients: ['Salmon', 'Broccoli', 'Olive oil', 'Lemon'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const UserProfileScreen()),
              );
            },
            child: const CircleAvatar(
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg'),
            ).animate().scale(duration: 400.ms),
          ),
        ),
        centerTitle: true,
        title: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildToggleItem("Chart", isChartView, () => setState(() => isChartView = true)),
              _buildToggleItem("Meals", !isChartView, () => setState(() => isChartView = false)),
            ],
          ),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FridgeInventoryScreen()),
            ),
            icon: const Icon(Icons.kitchen, color: Colors.black),
          ).animate().fadeIn(delay: 300.ms),
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RecipeScreen()),
            ),
            icon: const Icon(FontAwesomeIcons.utensils, color: Colors.black),
          ).animate().fadeIn(delay: 350.ms),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              Text(
                "Nutrition Circle",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2),
              const SizedBox(height: 20),
              _buildPeriodTabs(),
              const SizedBox(height: 40),
              if (isChartView) _buildNutritionRingChart() else _buildMealListView(),
              const SizedBox(height: 30),
              Text(
                "Recommended Recipes",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 600.ms),
              const SizedBox(height: 12),
              _buildRecipeCarousel(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleItem(String title, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isActive
              ? [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 5)]
              : [],
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildPeriodTabs() {
    final periods = ["Today", "Week", "Month", "3 Months", "6 Months"];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: periods.map((p) {
          bool isSelected = periods.indexOf(p) == 0;
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NutritionHistoryScreen()),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: isSelected ? Border.all(color: Colors.grey.withAlpha(_alphaFromOpacity(0.2))) : null,
              ),
              child: Text(
                p,
                style: TextStyle(color: isSelected ? Colors.black : Colors.grey, fontSize: 13),
              ),
            ),
          );
        }).toList(),
      ),
    ).animate().fadeIn(delay: 400.ms).slideX();
  }

  Widget _buildNutritionRingChart() {
    return SizedBox(
      height: 250,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 8,
              centerSpaceRadius: 85,
              startDegreeOffset: 270,
              sections: [
                _ringSection(20, const Color(0xFFF99D54), "20%"),
                _ringSection(27, const Color(0xFFC7F3D6), "27%"),
                _ringSection(12, const Color(0xFFFFD4E1), "12%"),
                _ringSection(7, const Color(0xFFFFF4BF), "7%"),
                _ringSection(26, const Color(0xFFFF8585), "26%"),
                _ringSection(8, const Color(0xFF90A4FF), "8%"),
              ],
            ),
          ).animate().rotate(duration: 800.ms, curve: Curves.easeOutBack),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Consumed:", style: TextStyle(color: Colors.grey, fontSize: 14)),
              Text("1982", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 42, color: Colors.black.withAlpha(_alphaFromOpacity(0.9)))),
              const Text("Kcal", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, fontSize: 16)),
            ],
          ).animate().scale(delay: 500.ms),
        ],
      ),
    );
  }

  PieChartSectionData _ringSection(double val, Color color, String title) {
    return PieChartSectionData(
      color: color,
      value: val,
      radius: 12,
      showTitle: true,
      title: title,
      titlePositionPercentageOffset: 1.6,
      titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54),
    );
  }

  Widget _buildMealListView() {
    return Column(
      children: meals.map((meal) => GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FoodDetailScreen(foodItem: meal),
            ),
          );
        },
        child: _buildMealItem(meal),
      )).toList(),
    );
  }

  Widget _buildMealItem(FoodItem meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.03)), blurRadius: 8)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(meal.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(meal.mealType, style: const TextStyle(color: Colors.orange, fontSize: 10, fontWeight: FontWeight.bold)),
                Text(meal.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(meal.description, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            children: [
              Text('${meal.calories} kcal', style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('${meal.quantity}x', style: const TextStyle(color: Colors.green, fontSize: 10)),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }



  Widget _buildRecipeCarousel() {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailScreen(recipe: recipes[index]),
                ),
              );
            },
            child: _buildRecipeCard(recipes[index]),
          );
        },
      ),
    );
  }

  Widget _buildRecipeCard(Recipe recipe) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 8)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(recipe.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(recipe.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('${recipe.calories} kcal • ${recipe.prepTime} min', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 4,
                  children: recipe.ingredients.take(2).map((i) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(i, style: const TextStyle(fontSize: 8)),
                  )).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (700 + 50).ms).slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: FRIDGE INVENTORY SCREEN
// ---------------------------------------------------------------------------

class FridgeInventoryScreen extends StatefulWidget {
  const FridgeInventoryScreen({super.key});

  @override
  State<FridgeInventoryScreen> createState() => _FridgeInventoryScreenState();
}

class _FridgeInventoryScreenState extends State<FridgeInventoryScreen> {
  final List<FoodItem> fridgeItems = [
    FoodItem(
      name: 'Eggplant',
      calories: 25,
      mealType: 'Vegetable',
      description: 'Fresh purple eggplant',
      imageUrl: 'https://cdn-icons-png.flaticon.com/512/765/765057.png',
      expiryDate: DateTime.now().add(const Duration(hours: 16)),
      quantity: 3,
    ),
    FoodItem(
      name: 'Lemon',
      calories: 34,
      mealType: 'Fruit',
      description: 'Fresh yellow lemons',
      imageUrl: 'https://cdn-icons-png.flaticon.com/512/744/744481.png',
      expiryDate: DateTime.now().add(const Duration(days: 2)),
      quantity: 5,
    ),
    FoodItem(
      name: 'Cow Milk',
      calories: 42,
      mealType: 'Dairy',
      description: 'Fresh whole milk',
      imageUrl: 'https://cdn-icons-png.flaticon.com/512/2405/2405454.png',
      expiryDate: DateTime.now().add(const Duration(days: 5)),
      quantity: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.black),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: const Text(
          'Fridge Inventory',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
              child: IconButton(
                icon: const Icon(FontAwesomeIcons.plus, color: Colors.black),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddFoodItemScreen()),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=1000',
              fit: BoxFit.cover,
            ).animate().fadeIn(duration: 1.seconds),
          ),
          ...fridgeItems.asMap().entries.map((entry) {
            int index = entry.key;
            FoodItem item = entry.value;
            return _floatingFoodItem(
              top: index == 0 ? 150 : null,
              bottom: index == 2 ? 120 : null,
              left: index == 1 ? 50 : null,
              right: index == 0 ? 40 : (index == 2 ? 60 : null),
              item: item,
              delay: 300 + (index * 200),
            );
          }),
        ],
      ),
    );
  }

  Widget _floatingFoodItem({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required FoodItem item,
    required int delay,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FoodDetailScreen(foodItem: item),
            ),
          );
        },
        child: Container(
          width: 160,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: item.name == 'Eggplant' ? const Color(0xFF90A4FF).withAlpha(_alphaFromOpacity(0.9)) :
            item.name == 'Lemon' ? const Color(0xFFFFE178).withAlpha(_alphaFromOpacity(0.9)) :
            const Color(0xFF81DEFF).withAlpha(_alphaFromOpacity(0.9)),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(50),
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(_alphaFromOpacity(0.2)),
                blurRadius: 15,
                offset: const Offset(5, 5),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.network(item.imageUrl, width: 50, height: 50).animate().shake(delay: 1.seconds),
                ],
              ),
              Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('${item.calories} kcal', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
              const SizedBox(height: 12),
              Text("Expired date:", style: TextStyle(fontSize: 10, color: Colors.black.withAlpha(_alphaFromOpacity(0.5)))),
              Text(_getExpiryText(item.expiryDate), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 4),
              Text('Qty: ${item.quantity}', style: const TextStyle(fontSize: 10)),
            ],
          ),
        ).animate().scale(delay: delay.ms, curve: Curves.elasticOut, duration: 600.ms),
      ),
    );
  }

  String _getExpiryText(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now).inHours;
    if (difference < 24) {
      return '$difference hours';
    } else {
      return '${(difference / 24).round()} days';
    }
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: FOOD DETAIL SCREEN
// ---------------------------------------------------------------------------

class FoodDetailScreen extends StatelessWidget {
  final FoodItem foodItem;

  const FoodDetailScreen({super.key, required this.foodItem});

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
          foodItem.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.penToSquare, color: Colors.orange),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              width: double.infinity,
              color: foodItem.mealType == 'Breakfast' ? const Color(0xFFFFB37B) :
              foodItem.mealType == 'Lunch' ? const Color(0xFFA5E6BB) :
              const Color(0xFF90A4FF),
              child: Center(
                child: Image.network(
                  foodItem.imageUrl,
                  height: 150,
                  width: 150,
                ),
              ),
            ).animate().fadeIn(),

            Padding(
              padding: const EdgeInsets.all(16),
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
                              foodItem.name,
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              foodItem.mealType,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${foodItem.calories} kcal',
                          style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 24),

                  _buildInfoRow('Quantity', '${foodItem.quantity}'),
                  _buildInfoRow('Expiry Date', _formatDate(foodItem.expiryDate)),
                  _buildInfoRow('Storage', foodItem.mealType == 'Dairy' ? 'Refrigerate' : 'Cool, dry place'),

                  const SizedBox(height: 24),

                  const Text(
                    'Nutrition Facts',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 12),

                  _buildNutritionBar('Protein', 5, 20),
                  _buildNutritionBar('Carbs', 10, 30),
                  _buildNutritionBar('Fat', 2, 15),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.orange),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Edit', style: TextStyle(color: Colors.orange)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const AddToMealScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Add to Meal'),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    ).animate().fadeIn().slideX();
  }

  Widget _buildNutritionBar(String label, int value, int max) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${value}g', style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: value / max,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation(Colors.orange),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: RECIPE DETAIL SCREEN
// ---------------------------------------------------------------------------

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            floating: false,
            pinned: true,
            backgroundColor: Colors.transparent,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.1)),
                    blurRadius: 10,
                  )
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ).animate().scale(),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    recipe.imageUrl,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withAlpha(_alphaFromOpacity(0.7)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipe.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.timer, color: Colors.white70, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${recipe.prepTime} min',
                              style: const TextStyle(color: Colors.white70),
                            ),
                            const SizedBox(width: 12),
                            const Icon(FontAwesomeIcons.fire, color: Colors.white70, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              '${recipe.calories} kcal',
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),
                const Text(
                  'Description',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  recipe.description,
                  style: const TextStyle(color: Colors.grey, height: 1.5),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Ingredients',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...recipe.ingredients.map((ingredient) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 16),
                      const SizedBox(width: 8),
                      Text(ingredient),
                    ],
                  ),
                )),
                const SizedBox(height: 24),
                const Text(
                  'Instructions',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildInstructionStep(1, 'Prepare all ingredients'),
                _buildInstructionStep(2, 'Cook according to recipe'),
                _buildInstructionStep(3, 'Serve and enjoy'),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CookingTimerScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Start Cooking', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep(int step, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.orange.withAlpha(_alphaFromOpacity(0.2)),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$step',
                style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: ADD FOOD ITEM SCREEN
// ---------------------------------------------------------------------------

class AddFoodItemScreen extends StatefulWidget {
  const AddFoodItemScreen({super.key});

  @override
  State<AddFoodItemScreen> createState() => _AddFoodItemScreenState();
}

class _AddFoodItemScreenState extends State<AddFoodItemScreen> {
  final List<String> categories = ['Fruit', 'Vegetable', 'Dairy', 'Meat', 'Grains'];
  String selectedCategory = 'Fruit';
  final TextEditingController nameController = TextEditingController();
  final TextEditingController caloriesController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();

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
        title: const Text(
          'Add Food Item',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Category', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: categories.map((category) => GestureDetector(
                onTap: () => setState(() => selectedCategory = category),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selectedCategory == category ? Colors.orange : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    category,
                    style: TextStyle(
                      color: selectedCategory == category ? Colors.white : Colors.grey[700],
                    ),
                  ),
                ),
              )).toList(),
            ),

            const SizedBox(height: 24),
            const Text('Food Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'Enter food name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Calories', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: caloriesController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'per 100g',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          suffixText: 'kcal',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Quantity', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: quantityController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Enter quantity',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Text('Expiry Date', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ListTile(
              tileColor: Colors.grey[50],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text('Select date'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () {},
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Add to Fridge', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: ADD TO MEAL SCREEN
// ---------------------------------------------------------------------------

class AddToMealScreen extends StatefulWidget {
  const AddToMealScreen({super.key});

  @override
  State<AddToMealScreen> createState() => _AddToMealScreenState();
}

class _AddToMealScreenState extends State<AddToMealScreen> {
  final List<String> mealTypes = ['Breakfast', 'Lunch', 'Dinner', 'Snack'];
  String selectedMeal = 'Breakfast';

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
        title: const Text(
          'Add to Meal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Meal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: mealTypes.map((meal) => GestureDetector(
                onTap: () => setState(() => selectedMeal = meal),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: selectedMeal == meal ? Colors.orange : Colors.grey[100],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    meal,
                    style: TextStyle(
                      color: selectedMeal == meal ? Colors.white : Colors.grey[700],
                      fontWeight: selectedMeal == meal ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              )).toList(),
            ),

            const SizedBox(height: 24),
            const Text('Portion Size', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Slider(
                    value: 100,
                    min: 0,
                    max: 500,
                    divisions: 10,
                    onChanged: (v) {},
                    activeColor: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('100g'),
                ),
              ],
            ),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Add to Meal', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: NUTRITION HISTORY SCREEN
// ---------------------------------------------------------------------------

class NutritionHistoryScreen extends StatelessWidget {
  const NutritionHistoryScreen({super.key});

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
        title: const Text(
          'Nutrition History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHistoryCard('Today', 1982, 2200),
            _buildHistoryCard('Yesterday', 1850, 2200),
            _buildHistoryCard('Mar 15', 2100, 2200),
            _buildHistoryCard('Mar 14', 1750, 2200),
            _buildHistoryCard('Mar 13', 1950, 2200),
            _buildHistoryCard('Mar 12', 2200, 2200),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard(String day, int consumed, int target) {
    double percentage = consumed / target;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.03)), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(day, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('$consumed / $target kcal'),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: percentage,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation(percentage >= 1 ? Colors.green : Colors.orange),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${(percentage * 100).toInt()}%',
                style: TextStyle(
                  color: percentage >= 1 ? Colors.green : Colors.orange,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: USER PROFILE SCREEN
// ---------------------------------------------------------------------------

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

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
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://randomuser.me/api/portraits/women/44.jpg'),
              ).animate().scale(),

              const SizedBox(height: 16),
              const Text(
                'Sarah Johnson',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const Text(
                'sarah.j@example.com',
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),
              _buildProfileStat('Age', '28'),
              _buildProfileStat('Weight', '65 kg'),
              _buildProfileStat('Height', '168 cm'),
              _buildProfileStat('Activity Level', 'Moderate'),

              const SizedBox(height: 24),
              const Text(
                'Dietary Preferences',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: [
                  _buildPreferenceChip('Vegetarian'),
                  _buildPreferenceChip('No Nuts'),
                  _buildPreferenceChip('Low Carb'),
                ],
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.orange),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text('Edit Profile', style: TextStyle(color: Colors.orange)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileStat(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildPreferenceChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 9: RECIPE SCREEN
// ---------------------------------------------------------------------------

class RecipeScreen extends StatelessWidget {
   RecipeScreen({super.key});

  final List<Recipe> recipes =  [
    Recipe(
      name: 'Healthy Breakfast Bowl',
      description: 'Start your day with this nutritious bowl',
      calories: 350,
      prepTime: 15,
      imageUrl: 'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?w=500',
      ingredients: ['Oats', 'Berries', 'Honey', 'Yogurt'],
    ),
    Recipe(
      name: 'Grilled Salmon',
      description: 'Perfectly grilled salmon with veggies',
      calories: 450,
      prepTime: 25,
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500',
      ingredients: ['Salmon', 'Broccoli', 'Olive oil', 'Lemon'],
    ),
    Recipe(
      name: 'Quinoa Salad',
      description: 'Fresh and healthy quinoa salad',
      calories: 320,
      prepTime: 20,
      imageUrl: 'https://images.unsplash.com/photo-1505576399279-565b52d4ac71?w=500',
      ingredients: ['Quinoa', 'Cucumber', 'Tomato', 'Feta'],
    ),Recipe(
      name: 'Healthy Breakfast Bowl',
      description: 'Start your day with this nutritious bowl',
      calories: 350,
      prepTime: 15,
      imageUrl: 'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?w=500',
      ingredients: ['Oats', 'Berries', 'Honey', 'Yogurt'],
    ),
    Recipe(
      name: 'Grilled Salmon',
      description: 'Perfectly grilled salmon with veggies',
      calories: 450,
      prepTime: 25,
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500',
      ingredients: ['Salmon', 'Broccoli', 'Olive oil', 'Lemon'],
    ),
    Recipe(
      name: 'Quinoa Salad',
      description: 'Fresh and healthy quinoa salad',
      calories: 320,
      prepTime: 20,
      imageUrl: 'https://images.unsplash.com/photo-1505576399279-565b52d4ac71?w=500',
      ingredients: ['Quinoa', 'Cucumber', 'Tomato', 'Feta'],
    ),Recipe(
      name: 'Healthy Breakfast Bowl',
      description: 'Start your day with this nutritious bowl',
      calories: 350,
      prepTime: 15,
      imageUrl: 'https://images.unsplash.com/photo-1517677208171-0bc6725a3e60?w=500',
      ingredients: ['Oats', 'Berries', 'Honey', 'Yogurt'],
    ),
    Recipe(
      name: 'Grilled Salmon',
      description: 'Perfectly grilled salmon with veggies',
      calories: 450,
      prepTime: 25,
      imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500',
      ingredients: ['Salmon', 'Broccoli', 'Olive oil', 'Lemon'],
    ),
    Recipe(
      name: 'Quinoa Salad',
      description: 'Fresh and healthy quinoa salad',
      calories: 320,
      prepTime: 20,
      imageUrl: 'https://images.unsplash.com/photo-1505576399279-565b52d4ac71?w=500',
      ingredients: ['Quinoa', 'Cucumber', 'Tomato', 'Feta'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Recipes',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.magnifyingGlass, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailScreen(recipe: recipes[index]),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.03)), blurRadius: 8)],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      recipes[index].imageUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recipes[index].name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          recipes[index].description,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.timer, size: 12, color: Colors.grey),
                            const SizedBox(width: 2),
                            Text(
                              '${recipes[index].prepTime} min',
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                            const SizedBox(width: 8),
                            const Icon(FontAwesomeIcons.fire, size: 12, color: Colors.orange),
                            const SizedBox(width: 2),
                            Text(
                              '${recipes[index].calories} kcal',
                              style: const TextStyle(fontSize: 10, color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.grey),
                ],
              ),
            ).animate().fadeIn(delay: (index * 50).ms).slideX(),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 10: COOKING TIMER SCREEN
// ---------------------------------------------------------------------------

class CookingTimerScreen extends StatefulWidget {
  const CookingTimerScreen({super.key});

  @override
  State<CookingTimerScreen> createState() => _CookingTimerScreenState();
}

class _CookingTimerScreenState extends State<CookingTimerScreen> {
  int _seconds = 900; // 15 minutes
  bool _isRunning = false;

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
        title: const Text(
          'Cooking Timer',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator(
                      value: _seconds / 900,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation(Colors.orange),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}',
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                      ),
                      const Text('Remaining', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ).animate().scale(),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      _isRunning = !_isRunning;
                    });
                  },
                  backgroundColor: Colors.orange,
                  child: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                ),
                const SizedBox(width: 20),
                FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      _seconds = 900;
                      _isRunning = false;
                    });
                  },
                  backgroundColor: Colors.grey[200],
                  foregroundColor: Colors.black,
                  child: const Icon(Icons.refresh),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}