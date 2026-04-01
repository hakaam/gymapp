import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enum for Quest categories as requested
enum QuestCategory { daily, exclusive, streak }

class QuestItemData {
  final String title;
  final String description;
  final IconData icon;
  final Color iconBgColor;
  final int reward;
  final String detailScreen;
  final String imageUrl;

  QuestItemData({
    required this.title,
    required this.description,
    required this.icon,
    required this.iconBgColor,
    required this.reward,
    required this.detailScreen,
    required this.imageUrl,
  });
}

class UserStats {
  final int totalPoints;
  final int dailyCompleted;
  final int totalQuests;
  final int streakDays;
  final int exclusiveCompleted;

  UserStats({
    required this.totalPoints,
    required this.dailyCompleted,
    required this.totalQuests,
    required this.streakDays,
    required this.exclusiveCompleted,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: QUEST SCREEN (MAIN)
// ---------------------------------------------------------------------------

class QuestScreenqwertt extends StatefulWidget {
  const QuestScreenqwertt({super.key});

  @override
  State<QuestScreenqwertt> createState() => QuestScreenqwerttState();
}

class QuestScreenqwerttState extends State<QuestScreenqwertt> {
  QuestCategory selectedCategory = QuestCategory.daily;
  UserStats userStats = UserStats(
    totalPoints: 150,
    dailyCompleted: 4,
    totalQuests: 7,
    streakDays: 12,
    exclusiveCompleted: 2,
  );

  final List<QuestItemData> dailyQuests = [
    QuestItemData(
      title: "Weight",
      description: "Log your weight progress.",
      icon: FontAwesomeIcons.weightHanging,
      iconBgColor: const Color(0xFFFFF9C4),
      reward: 10,
      detailScreen: "weight",
      imageUrl: "https://images.unsplash.com/photo-1576678927484-cc907957088c?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "Water intake",
      description: "Monitor daily water intake.",
      icon: FontAwesomeIcons.droplet,
      iconBgColor: const Color(0xFFB3E5FC),
      reward: 10,
      detailScreen: "water",
      imageUrl: "https://images.unsplash.com/photo-1548839140-29a749e1cf4d?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "Meals",
      description: "What's on your plate?",
      icon: FontAwesomeIcons.utensils,
      iconBgColor: const Color(0xFFF8BBD0),
      reward: 10,
      detailScreen: "meals",
      imageUrl: "https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "Sleep",
      description: "Log your sleep duration.",
      icon: FontAwesomeIcons.bed,
      iconBgColor: const Color(0xFFDCEDC8),
      reward: 10,
      detailScreen: "sleep",
      imageUrl: "https://images.unsplash.com/photo-1541781774459-bb2af2f05b55?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "Mood",
      description: "How's your mood?",
      icon: FontAwesomeIcons.faceMeh,
      iconBgColor: const Color(0xFFB2DFDB),
      reward: 10,
      detailScreen: "mood",
      imageUrl: "https://images.unsplash.com/photo-1516585427167-9f4af9627e6c?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "Bowel Movement",
      description: "Track your gut health.",
      icon: FontAwesomeIcons.toilet,
      iconBgColor: const Color(0xFFFFF176),
      reward: 10,
      detailScreen: "bowel",
      imageUrl: "https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?q=80&w=500&auto=format&fit=crop",
    ),
  ];

  final List<QuestItemData> exclusiveQuests = [
    QuestItemData(
      title: "Workout Streak",
      description: "Complete 7 days of workouts",
      icon: FontAwesomeIcons.fire,
      iconBgColor: const Color(0xFFFFCDD2),
      reward: 50,
      detailScreen: "streak",
      imageUrl: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "Meal Prep",
      description: "Prepare 5 healthy meals",
      icon: FontAwesomeIcons.kitchenSet,
      iconBgColor: const Color(0xFFC8E6C9),
      reward: 75,
      detailScreen: "mealprep",
      imageUrl: "https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "New PR",
      description: "Set a personal record",
      icon: FontAwesomeIcons.trophy,
      iconBgColor: const Color(0xFFFFF9C4),
      reward: 100,
      detailScreen: "pr",
      imageUrl: "https://images.unsplash.com/photo-1530549387789-4c1017266635?q=80&w=500&auto=format&fit=crop",
    ),
  ];

  final List<QuestItemData> streakQuests = [
    QuestItemData(
      title: "7-Day Streak",
      description: "Log in for 7 consecutive days",
      icon: FontAwesomeIcons.calendarCheck,
      iconBgColor: const Color(0xFFB3E5FC),
      reward: 100,
      detailScreen: "streak7",
      imageUrl: "https://images.unsplash.com/photo-1506784983877-45594efa4cbe?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "30-Day Streak",
      description: "Log in for 30 consecutive days",
      icon: FontAwesomeIcons.crown,
      iconBgColor: const Color(0xFFFFF9C4),
      reward: 500,
      detailScreen: "streak30",
      imageUrl: "https://images.unsplash.com/photo-1506784983877-45594efa4cbe?q=80&w=500&auto=format&fit=crop",
    ),
    QuestItemData(
      title: "100-Day Streak",
      description: "Log in for 100 consecutive days",
      icon: FontAwesomeIcons.star,
      iconBgColor: const Color(0xFFDCEDC8),
      reward: 1000,
      detailScreen: "streak100",
      imageUrl: "https://images.unsplash.com/photo-1506784983877-45594efa4cbe?q=80&w=500&auto=format&fit=crop",
    ),
  ];

  List<QuestItemData> get currentQuests {
    switch (selectedCategory) {
      case QuestCategory.daily:
        return dailyQuests;
      case QuestCategory.exclusive:
        return exclusiveQuests;
      case QuestCategory.streak:
        return streakQuests;
    }
  }

  void _navigateToDetail(BuildContext context, QuestItemData quest) {
    switch (quest.detailScreen) {
      case "weight":
        Navigator.push(context, MaterialPageRoute(builder: (context) => WeightQuestDetailScreen(quest: quest)));
        break;
      case "water":
        Navigator.push(context, MaterialPageRoute(builder: (context) => WaterIntakeQuestScreen(quest: quest)));
        break;
      case "meals":
        Navigator.push(context, MaterialPageRoute(builder: (context) => MealsQuestScreen(quest: quest)));
        break;
      case "sleep":
        Navigator.push(context, MaterialPageRoute(builder: (context) => SleepQuestScreen(quest: quest)));
        break;
      case "mood":
        Navigator.push(context, MaterialPageRoute(builder: (context) => MoodQuestScreen(quest: quest)));
        break;

      case "streak":
        Navigator.push(context, MaterialPageRoute(builder: (context) => WorkoutStreakScreen(quest: quest)));
        break;
      case "mealprep":
        Navigator.push(context, MaterialPageRoute(builder: (context) => MealPrepScreen(quest: quest)));
        break;
      case "pr":
        Navigator.push(context, MaterialPageRoute(builder: (context) => PersonalRecordScreen(quest: quest)));
        break;
      default:
        Navigator.push(context, MaterialPageRoute(builder: (context) => QuestDetailScreen(quest: quest)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.black),
              onPressed: () => Navigator.maybePop(context),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(delay: 100.ms),
        ),
        title: Text(
          "Quest",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RewardsShopScreen()),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.stars, color: Color(0xFFFFD54F), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      "${userStats.totalPoints}",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.2, end: 0),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const SizedBox(height: 8),

              // Progress Card
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const QuestProgressScreen()),
                  );
                },
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            "${userStats.dailyCompleted}/${userStats.totalQuests}",
                            style: GoogleFonts.poppins(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ).animate().fadeIn().scale(duration: 600.ms),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Daily Quests",
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                _buildProgressBar(userStats.dailyCompleted / userStats.totalQuests),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Complete all your daily quests to get 70 bonus coins!",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.black.withAlpha(_alphaFromOpacity(0.6)),
                        ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(delay: 300.ms),
                    ],
                  ),
                ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1, end: 0),
              ),

              const SizedBox(height: 2),

              // Stats Row
              Row(
                children: [
                  _buildStatCard("Streak", "${userStats.streakDays} days", Icons.local_fire_department, Colors.orange),
                  _buildStatCard("Exclusive", "${userStats.exclusiveCompleted} done", Icons.stars, Colors.purple),
                  _buildStatCard("Points", "${userStats.totalPoints}", Icons.monetization_on, Colors.green),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 3),

              // Custom Tab Bar
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(35),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    _buildTabItem("Daily", QuestCategory.daily),
                    _buildTabItem("Exclusive", QuestCategory.exclusive),
                    _buildTabItem("Streak", QuestCategory.streak),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).slideX(),

              const SizedBox(height: 2),

              // Quests List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: currentQuests.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => _navigateToDetail(context, currentQuests[index]),
                    child: _buildQuestCard(currentQuests[index], index),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ).animate().fadeIn().scale(),
    );
  }

  Widget _buildProgressBar(double progress) {
    return Container(
      height: 24,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CustomPaint(
                painter: TexturedBackgroundPainter(),
              ),
            ),
          ),
          FractionallySizedBox(
            widthFactor: progress,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFC6FF00),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          if (progress > 0)
            Positioned(
              left: (MediaQuery.of(context).size.width * 0.4) * progress,
              top: -2,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFF33691E),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFC6FF00), width: 3),
                ),
              ),
            ).animate().scale(delay: 600.ms, duration: 400.ms, curve: Curves.elasticOut),
        ],
      ),
    ).animate().shimmer(delay: 1.seconds, duration: 1.5.seconds);
  }

  Widget _buildTabItem(String label, QuestCategory category) {
    bool isSelected = selectedCategory == category;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedCategory = category),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? Colors.black : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestCard(QuestItemData quest, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: quest.iconBgColor,
              shape: BoxShape.circle,
            ),
            child: FaIcon(
              quest.icon,
              size: 18,
              color: Colors.black.withAlpha(_alphaFromOpacity(0.7)),
            ),
          ).animate().scale(delay: (index * 100).ms, duration: 400.ms),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quest.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  quest.description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.withAlpha(_alphaFromOpacity(0.3))),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Text(
                  "Go",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.stars, color: Color(0xFFFFD54F), size: 16),
                const SizedBox(width: 2),
                Text(
                  "+${quest.reward}",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ).animate().shake(delay: 2.seconds, duration: 500.ms),
        ],
      ),
    ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1, end: 0);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: QUEST DETAIL SCREEN (GENERIC)
// ---------------------------------------------------------------------------

class QuestDetailScreen extends StatelessWidget {
  final QuestItemData quest;

  const QuestDetailScreen({super.key, required this.quest});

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
        title: Text(
          quest.title,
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
                quest.imageUrl,
                fit: BoxFit.cover,
              ),
            ).animate().fadeIn(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: quest.iconBgColor,
                          shape: BoxShape.circle,
                        ),
                        child: FaIcon(quest.icon, size: 24),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              quest.title,
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              quest.description,
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 24),

                  _buildInfoCard("Reward", "${quest.reward} points", Icons.stars, const Color(0xFFFFD54F)),
                  _buildInfoCard("Status", "Not started", Icons.info_outline, Colors.blue),
                  _buildInfoCard("Time", "Today", Icons.access_time, Colors.green),

                  const SizedBox(height: 24),

                  Text(
                    "How to complete",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 12),

                  _buildStep("1", "Open the tracking feature"),
                  _buildStep("2", "Log your daily progress"),
                  _buildStep("3", "Complete the required action"),
                  _buildStep("4", "Claim your reward"),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text(
                        "Start Quest",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  value,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms).slideX();
  }

  Widget _buildStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: GoogleFonts.poppins(fontSize: 14),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WEIGHT QUEST DETAIL SCREEN
// ---------------------------------------------------------------------------

class WeightQuestDetailScreen extends StatefulWidget {
  final QuestItemData quest;

  const WeightQuestDetailScreen({super.key, required this.quest});

  @override
  State<WeightQuestDetailScreen> createState() => _WeightQuestDetailScreenState();
}

class _WeightQuestDetailScreenState extends State<WeightQuestDetailScreen> {
  final double _currentWeight = 72.5;
  final double _targetWeight = 70.0;
  final TextEditingController _weightController = TextEditingController();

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
          "Track Weight",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: widget.quest.iconBgColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      top: 20,
                      child: FaIcon(
                        widget.quest.icon,
                        size: 80,
                        color: Colors.black.withAlpha(_alphaFromOpacity(0.1)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Current Weight",
                            style: GoogleFonts.poppins(color: Colors.grey[700]),
                          ),
                          Text(
                            "$_currentWeight kg",
                            style: GoogleFonts.poppins(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Text(
                "Track Progress",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Progress to goal",
                          style: GoogleFonts.poppins(),
                        ),
                        Text(
                          "${((_targetWeight / _currentWeight) * 100).toStringAsFixed(1)}%",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: _targetWeight / _currentWeight,
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation(Colors.green),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Start: 75.0 kg",
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                        ),
                        Text(
                          "Goal: $_targetWeight kg",
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 24),

              Text(
                "Log New Weight",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TextField(
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Enter your weight (kg)",
                    border: InputBorder.none,
                    suffixText: "kg",
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.grey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text("Cancel"),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuestCompletionScreen(
                              quest: widget.quest,
                              pointsEarned: widget.quest.reward,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text("Save"),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WATER INTAKE QUEST SCREEN
// ---------------------------------------------------------------------------

class WaterIntakeQuestScreen extends StatefulWidget {
  final QuestItemData quest;

  const WaterIntakeQuestScreen({super.key, required this.quest});

  @override
  State<WaterIntakeQuestScreen> createState() => _WaterIntakeQuestScreenState();
}

class _WaterIntakeQuestScreenState extends State<WaterIntakeQuestScreen> {
  int _currentIntake = 0;
  final int _targetIntake = 8;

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
          "Water Intake",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFB3E5FC),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      bottom: 20,
                      child: FaIcon(
                        FontAwesomeIcons.droplet,
                        size: 100,
                        color: Colors.white.withAlpha(_alphaFromOpacity(0.3)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "$_currentIntake / $_targetIntake",
                            style: GoogleFonts.poppins(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "glasses",
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Text(
                "Add Water",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Row(
                children: [
                  _buildWaterButton(1),
                  _buildWaterButton(2),
                  _buildWaterButton(3),
                  _buildWaterButton(4),
                ],
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _currentIntake >= _targetIntake
                      ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuestCompletionScreen(
                          quest: widget.quest,
                          pointsEarned: widget.quest.reward,
                        ),
                      ),
                    );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    _currentIntake >= _targetIntake
                        ? "Claim Reward"
                        : "Complete ${_targetIntake - _currentIntake} more",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWaterButton(int glasses) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () {
            setState(() {
              _currentIntake = (_currentIntake + glasses).clamp(0, _targetIntake);
            });
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB3E5FC),
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: Column(
            children: [
              FaIcon(FontAwesomeIcons.droplet, size: 20),
              const SizedBox(height: 4),
              Text(
                "+$glasses",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: MEALS QUEST SCREEN
// ---------------------------------------------------------------------------

class MealsQuestScreen extends StatefulWidget {
  final QuestItemData quest;

  const MealsQuestScreen({super.key, required this.quest});

  @override
  State<MealsQuestScreen> createState() => _MealsQuestScreenState();
}

class _MealsQuestScreenState extends State<MealsQuestScreen> {
  List<bool> mealsLogged = [false, false, false, false];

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
          "Log Meals",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildMealCard("Breakfast", "08:00 AM", 0),
              _buildMealCard("Lunch", "01:00 PM", 1),
              _buildMealCard("Snack", "04:30 PM", 2),
              _buildMealCard("Dinner", "08:00 PM", 3),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: mealsLogged.every((logged) => logged)
                      ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuestCompletionScreen(
                          quest: widget.quest,
                          pointsEarned: widget.quest.reward,
                        ),
                      ),
                    );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    mealsLogged.every((logged) => logged)
                        ? "Claim Reward"
                        : "Log all meals to continue",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealCard(String meal, String time, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          mealsLogged[index] = true;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: mealsLogged[index] ? const Color(0xFFC8E6C9) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: mealsLogged[index] ? Colors.green : Colors.grey[300]!,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: mealsLogged[index] ? Colors.green : Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.restaurant,
                color: mealsLogged[index] ? Colors.white : Colors.grey,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    meal,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: mealsLogged[index] ? Colors.green[900] : Colors.black,
                    ),
                  ),
                  Text(
                    time,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            if (mealsLogged[index])
              const Icon(Icons.check_circle, color: Colors.green),
          ],
        ),
      ).animate().fadeIn(delay: (index * 100).ms),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: SLEEP QUEST SCREEN
// ---------------------------------------------------------------------------

class SleepQuestScreen extends StatefulWidget {
  final QuestItemData quest;

  const SleepQuestScreen({super.key, required this.quest});

  @override
  State<SleepQuestScreen> createState() => _SleepQuestScreenState();
}

class _SleepQuestScreenState extends State<SleepQuestScreen> {
  double _sleepHours = 7.5;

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
          "Sleep Log",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF5C6BC0),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      top: 20,
                      child: FaIcon(
                        FontAwesomeIcons.bed,
                        size: 80,
                        color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "${_sleepHours.toStringAsFixed(1)}h",
                            style: GoogleFonts.poppins(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Sleep Duration",
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Text(
                "Hours Slept",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Slider(
                      value: _sleepHours,
                      min: 0,
                      max: 12,
                      divisions: 24,
                      onChanged: (value) {
                        setState(() {
                          _sleepHours = value;
                        });
                      },
                      activeColor: const Color(0xFF5C6BC0),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("0h", style: GoogleFonts.poppins(fontSize: 12)),
                        Text("12h", style: GoogleFonts.poppins(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: _buildTimeButton(-0.5),
                  ),
                  Expanded(
                    child: _buildTimeButton(0.5),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuestCompletionScreen(
                          quest: widget.quest,
                          pointsEarned: widget.quest.reward,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Save & Continue",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 400.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeButton(double delta) {
    return Container(
      margin: const EdgeInsets.all(4),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _sleepHours = (_sleepHours + delta).clamp(0, 12);
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[100],
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          delta > 0 ? "+${delta}h" : "$delta h",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: MOOD QUEST SCREEN
// ---------------------------------------------------------------------------

class MoodQuestScreen extends StatefulWidget {
  final QuestItemData quest;

  const MoodQuestScreen({super.key, required this.quest});

  @override
  State<MoodQuestScreen> createState() => _MoodQuestScreenState();
}

class _MoodQuestScreenState extends State<MoodQuestScreen> {
  int _selectedMood = -1;

  final List<Map<String, dynamic>> moods = [
    {"icon": FontAwesomeIcons.faceSmile, "label": "Great", "color": Colors.green},
    {"icon": FontAwesomeIcons.faceMeh, "label": "Okay", "color": Colors.orange},
    {"icon": FontAwesomeIcons.faceFrown, "label": "Bad", "color": Colors.red},
    {"icon": FontAwesomeIcons.faceAngry, "label": "Terrible", "color": Colors.purple},
  ];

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
          "Mood Tracker",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFB2DFDB),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Center(
                  child: Text(
                    "How are you feeling today?",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Text(
                "Select your mood",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Row(
                children: List.generate(moods.length, (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedMood = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.all(4),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: _selectedMood == index
                              ? moods[index]["color"].withAlpha(_alphaFromOpacity(0.2))
                              : Colors.grey[50],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: _selectedMood == index
                                ? moods[index]["color"]
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            FaIcon(
                              moods[index]["icon"],
                              color: moods[index]["color"],
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              moods[index]["label"],
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: (300 + index * 50).ms);
                }),
              ),

              if (_selectedMood != -1) ...[
                const SizedBox(height: 24),

                TextField(
                  decoration: InputDecoration(
                    hintText: "Add a note (optional)",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  maxLines: 3,
                ).animate().fadeIn(delay: 500.ms),
              ],

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _selectedMood != -1
                      ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuestCompletionScreen(
                          quest: widget.quest,
                          pointsEarned: widget.quest.reward,
                        ),
                      ),
                    );
                  }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Save Mood",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: BOWEL QUEST SCREEN
// ---------------------------------------------------------------------------



// ---------------------------------------------------------------------------
// SCREEN 9: WORKOUT STREAK SCREEN
// ---------------------------------------------------------------------------

class WorkoutStreakScreen extends StatelessWidget {
  final QuestItemData quest;

  const WorkoutStreakScreen({super.key, required this.quest});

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
          "Workout Streak",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.orange, Colors.red],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: 20,
                      top: 20,
                      child: FaIcon(
                        FontAwesomeIcons.fire,
                        size: 80,
                        color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "7",
                            style: GoogleFonts.poppins(
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Day Streak",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      "Current Streak: 7 days",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "You need 7 days to complete this quest",
                      style: GoogleFonts.poppins(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: 7 / 7,
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation(Colors.green),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Quest Complete!",
                      style: GoogleFonts.poppins(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuestCompletionScreen(
                          quest: quest,
                          pointsEarned: quest.reward,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Claim Reward",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 300.ms),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 10: MEAL PREP SCREEN
// ---------------------------------------------------------------------------

class MealPrepScreen extends StatelessWidget {
  final QuestItemData quest;

  const MealPrepScreen({super.key, required this.quest});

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
          "Meal Prep",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _buildMealPrepItem("Breakfast", "Oatmeal with berries", true),
              _buildMealPrepItem("Lunch", "Grilled chicken salad", true),
              _buildMealPrepItem("Snack", "Greek yogurt", false),
              _buildMealPrepItem("Dinner", "Salmon with veggies", false),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Progress", style: GoogleFonts.poppins()),
                        Text("2/5", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: 0.4,
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation(Colors.green),
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.grey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Complete ${3 - 2} more",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealPrepItem(String meal, String description, bool isDone) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFC8E6C9) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDone ? Colors.green : Colors.grey[300]!,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDone ? Colors.green : Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.restaurant_menu,
              color: isDone ? Colors.white : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    color: isDone ? Colors.green[900] : Colors.black,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: isDone ? Colors.green[700] : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          if (isDone)
            const Icon(Icons.check_circle, color: Colors.green),
        ],
      ),
    ).animate().fadeIn();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 11: PERSONAL RECORD SCREEN
// ---------------------------------------------------------------------------

class PersonalRecordScreen extends StatelessWidget {
  final QuestItemData quest;

  const PersonalRecordScreen({super.key, required this.quest});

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
          "Personal Record",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.amber, Colors.orange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    const FaIcon(
                      FontAwesomeIcons.trophy,
                      size: 60,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Bench Press",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Current PR: 80 kg",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "New Personal Record (kg)",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => QuestCompletionScreen(
                                quest: quest,
                                pointsEarned: quest.reward,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          "Save New Record",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 12: QUEST COMPLETION SCREEN
// ---------------------------------------------------------------------------

class QuestCompletionScreen extends StatelessWidget {
  final QuestItemData quest;
  final int pointsEarned;

  const QuestCompletionScreen({
    super.key,
    required this.quest,
    required this.pointsEarned,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: quest.iconBgColor,
                shape: BoxShape.circle,
              ),
              child: FaIcon(
                quest.icon,
                size: 60,
                color: Colors.black,
              ),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            Text(
              "Quest Complete!",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            Text(
              quest.title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 32),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Text(
                    "You earned",
                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.stars, color: Color(0xFFFFD54F), size: 32),
                      const SizedBox(width: 8),
                      Text(
                        "$pointsEarned points",
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RewardsShopScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Browse Rewards",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text(
                "Back to Quests",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 13: QUEST PROGRESS SCREEN
// ---------------------------------------------------------------------------

class QuestProgressScreen extends StatelessWidget {
  const QuestProgressScreen({super.key});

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
          "Quest Progress",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple, Colors.blue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "This Week",
                              style: GoogleFonts.poppins(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "42 Quests",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Points Earned",
                              style: GoogleFonts.poppins(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "1,280",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Text(
                "Daily Progress",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              _buildDayProgress("Monday", 6, 7),
              _buildDayProgress("Tuesday", 5, 7),
              _buildDayProgress("Wednesday", 7, 7),
              _buildDayProgress("Thursday", 4, 7),
              _buildDayProgress("Friday", 3, 7),
              _buildDayProgress("Saturday", 2, 7),
              _buildDayProgress("Sunday", 0, 7),

              const SizedBox(height: 24),

              Text(
                "Achievements",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 16),

              _buildAchievementCard("7-Day Streak", "Completed all quests for 7 days", "150", 0),
              _buildAchievementCard("Early Bird", "Completed 10 morning quests", "100", 1),
              _buildAchievementCard("Consistency King", "30 days active", "300", 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayProgress(String day, int completed, int total) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              day,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: completed / total,
                  backgroundColor: Colors.grey[200],
                  valueColor: const AlwaysStoppedAnimation(Colors.green),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 4),
                Text(
                  "$completed/$total completed",
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }

  Widget _buildAchievementCard(String title, String description, String points, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFFFD54F),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.emoji_events, color: Colors.white),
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
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            "$points pts",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (500 + index * 50).ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 14: REWARDS SHOP SCREEN
// ---------------------------------------------------------------------------

class RewardsShopScreen extends StatelessWidget {
  const RewardsShopScreen({super.key});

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
        title: Text(
          "Rewards Shop",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.stars, color: Color(0xFFFFD54F), size: 16),
                  const SizedBox(width: 4),
                  Text(
                    "150",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Featured Rewards",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 16),

              _buildRewardCard(
                "Premium Pass",
                "1 Month Premium Access",
                500,
                "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=500&auto=format&fit=crop",
              ),
              _buildRewardCard(
                "Personal Training",
                "1 Session with Pro Trainer",
                800,
                "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=500&auto=format&fit=crop",
              ),
              _buildRewardCard(
                "Nutrition Guide",
                "Custom Meal Plan",
                300,
                "https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=500&auto=format&fit=crop",
              ),
              _buildRewardCard(
                "Workout Gear",
                "Premium Water Bottle",
                200,
                "https://images.unsplash.com/photo-1548839140-29a749e1cf4d?q=80&w=500&auto=format&fit=crop",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRewardCard(String title, String description, int points, String imageUrl) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
            child: Image.network(
              imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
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
                    description,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD54F).withAlpha(_alphaFromOpacity(0.2)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.stars, size: 14, color: Color(0xFFFFD54F)),
                        const SizedBox(width: 4),
                        Text(
                          "$points pts",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// CUSTOM PAINTER
// ---------------------------------------------------------------------------

class TexturedBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.grey.withAlpha(40)
      ..strokeWidth = 1.0;

    double spacing = 4.0;
    for (double i = spacing; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i - 10, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}