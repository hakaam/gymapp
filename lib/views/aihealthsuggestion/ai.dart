import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AiHealthSuggestionsScreen extends StatefulWidget {
  const AiHealthSuggestionsScreen({super.key});

  @override
  State<AiHealthSuggestionsScreen> createState() => _AiHealthSuggestionsScreenState();
}

class _AiHealthSuggestionsScreenState extends State<AiHealthSuggestionsScreen> {
  final List<Map<String, dynamic>> _suggestions = [
    {
      'title': 'Workout Guidance',
      'subtitle': 'Chest · Upper Body',
      'gradientColors': const [Color(0xFFD4F1F9), Color(0xFFD9F4FC)],
      'avatars': const [
        "https://randomuser.me/api/portraits/men/32.jpg",
        "https://randomuser.me/api/portraits/women/44.jpg",
        "https://randomuser.me/api/portraits/women/65.jpg",
        "https://randomuser.me/api/portraits/men/85.jpg",
        "https://randomuser.me/api/portraits/men/11.jpg",
      ],
      'screen': WorkoutGuidanceDetailScreen(),
    },
    {
      'title': 'Nutrition Guidance',
      'subtitle': 'Chest · Upper Body',
      'gradientColors': const [Color(0xFFE1F0FF), Color(0xFFE8EAF6)],
      'avatars': const [
        "https://randomuser.me/api/portraits/men/1.jpg",
        "https://randomuser.me/api/portraits/men/22.jpg",
        "https://randomuser.me/api/portraits/women/23.jpg",
        "https://randomuser.me/api/portraits/women/24.jpg",
        "https://randomuser.me/api/portraits/women/25.jpg",
      ],
      'screen': NutritionGuidanceDetailScreen(),
    },
    {
      'title': 'Meal Plan',
      'subtitle': 'Chest · Upper Body',
      'gradientColors': const [Color(0xFFF3E5F5), Color(0xFFFCE4EC)],
      'avatars': const [
        "https://randomuser.me/api/portraits/women/50.jpg",
        "https://randomuser.me/api/portraits/women/51.jpg",
        "https://randomuser.me/api/portraits/women/52.jpg",
        "https://randomuser.me/api/portraits/men/53.jpg",
        "https://randomuser.me/api/portraits/men/54.jpg",
      ],
      'screen': MealPlanDetailScreen(),
    },
    {
      'title': 'Recipes Management',
      'subtitle': 'Chest · Upper Body',
      'gradientColors': const [Color(0xFFFCE4EC), Color(0xFFFFEBEE)],
      'avatars': const [
        "https://randomuser.me/api/portraits/men/60.jpg",
        "https://randomuser.me/api/portraits/women/61.jpg",
        "https://randomuser.me/api/portraits/men/62.jpg",
        "https://randomuser.me/api/portraits/men/63.jpg",
        "https://randomuser.me/api/portraits/men/64.jpg",
      ],
      'screen': RecipesManagementDetailScreen(),
    },
  ];

  void _navigateToScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().scale(),
        title: Text(
          "AI Health Suggestions",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(duration: 500.ms),
        actions: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFCBEFFF).withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.search, color: Colors.black87, size: 20),
          ).animate().scale(delay: 100.ms),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => _navigateToScreen(const AIChatScreen()),
            child: Container(
              width: 40,
              height: 40,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFCBEFFF).withValues(alpha: 0.8),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: FaIcon(FontAwesomeIcons.robot, size: 18, color: Colors.black87),
              ),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const SizedBox(height: 1),

              // Header with AI Recommendation
              GestureDetector(
                onTap: () => _navigateToScreen(const PersonalizedPlanScreen()),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 3),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [const Color(0xFF8B78FF), const Color(0xFFFF7E55)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF8B78FF).withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'AI Recommendation',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Personalized Plan for You',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'View Details',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: FaIcon(
                            FontAwesomeIcons.robot,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 50.ms).slideY(),
              ),

              const SizedBox(height: 5),

              // AI Suggestions Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'AI Suggestions',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _navigateToScreen(const AllSuggestionsScreen()),
                    child: Text(
                      'View All',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF8B78FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 100.ms),

              const SizedBox(height: 2),

              // Suggestion Cards
              ...List.generate(_suggestions.length, (index) {
                final suggestion = _suggestions[index];
                return SuggestionCard(
                  title: suggestion['title'],
                  subtitle: suggestion['subtitle'],
                  gradientColors: suggestion['gradientColors'],
                  avatars: suggestion['avatars'],
                  delay: index * 100,
                  onTap: () => _navigateToScreen(suggestion['screen']),
                );
              }),

              const SizedBox(height: 10),

              // Navigation Button to Previous Screen
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: Text(
                    'Back to Schedule',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFFFF7E55),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class SuggestionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Color> gradientColors;
  final List<String> avatars;
  final int delay;
  final VoidCallback onTap;

  const SuggestionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.gradientColors,
    required this.avatars,
    required this.delay,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withValues(alpha: 0.6), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: gradientColors.last.withValues(alpha: 0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Avatars and Arrow Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Avatar Stack
                SizedBox(
                  height: 44,
                  width: 140,
                  child: Stack(
                    children: List.generate(avatars.length, (index) {
                      return Positioned(
                        left: index * 22.0,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2.5),
                            image: DecorationImage(
                              image: NetworkImage(avatars[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ).animate().scale(
                          delay: (delay + (index * 30)).ms,
                          duration: 300.ms,
                        ),
                      );
                    }),
                  ),
                ),

                // Arrow Button
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(
                    color: Color(0xFF64B5F6),
                    shape: BoxShape.circle,
                  ),
                  child: Transform.rotate(
                    angle: -0.5,
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ).animate().scale(delay: (delay + 150).ms),
              ],
            ),

            const SizedBox(height: 2),

            // Bottom Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      subtitle.split(' · ')[0],
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF7E55),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      subtitle.split(' · ')[1],
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ).animate().slideY(
        begin: 0.2,
        duration: 500.ms,
        delay: delay.ms,
        curve: Curves.easeOutQuad,
      ).fadeIn(),
    );
  }
}

// ---------------------------------------------------------------------------
// ADDITIONAL SCREENS FOR NAVIGATION
// ---------------------------------------------------------------------------

// Screen 2: Personalized Plan Screen
class PersonalizedPlanScreen extends StatefulWidget {
  const PersonalizedPlanScreen({super.key});

  @override
  State<PersonalizedPlanScreen> createState() => _PersonalizedPlanScreenState();
}

class _PersonalizedPlanScreenState extends State<PersonalizedPlanScreen> {
  final List<Map<String, dynamic>> _dailyPlans = [
    {'day': 'Mon', 'workout': 'Upper Body', 'meals': '2,200 cal', 'progress': 0.8},
    {'day': 'Tue', 'workout': 'Cardio', 'meals': '2,000 cal', 'progress': 0.6},
    {'day': 'Wed', 'workout': 'Lower Body', 'meals': '2,300 cal', 'progress': 0.4},
    {'day': 'Thu', 'workout': 'Yoga', 'meals': '1,900 cal', 'progress': 0.3},
    {'day': 'Fri', 'workout': 'Full Body', 'meals': '2,400 cal', 'progress': 0.2},
    {'day': 'Sat', 'workout': 'HIIT', 'meals': '2,100 cal', 'progress': 0.1},
    {'day': 'Sun', 'workout': 'Rest', 'meals': '1,800 cal', 'progress': 0.0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Your Personalized Plan',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: const NetworkImage(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
            ).animate().scale(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // User Info Card
              Container(
                margin: const EdgeInsets.symmetric(vertical: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFF8B78FF), const Color(0xFFFF7E55)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8B78FF).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'John Anderson',
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Intermediate · 6 weeks left',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatColumn('Height', '6\'1"', Colors.white),
                        _buildStatColumn('Weight', '185 lbs', Colors.white),
                        _buildStatColumn('BMI', '24.5', Colors.white),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(),

              const SizedBox(height: 24),

              // Weekly Plan Header
              Text(
                'Weekly Plan',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              // Weekly Plan Cards
              ...List.generate(_dailyPlans.length, (index) {
                final plan = _dailyPlans[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 7),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: index == 0 ? const Color(0xFFFF7E55) : const Color(0xFF8B78FF).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            plan['day'],
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: index == 0 ? Colors.white : const Color(0xFF8B78FF),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              plan['workout'],
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              plan['meals'],
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: index == 0 ? const Color(0xFFFF7E55).withValues(alpha: 0.1) : Colors.transparent,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${(plan['progress'] * 100).toInt()}%',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: index == 0 ? const Color(0xFFFF7E55) : Colors.grey,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          SizedBox(
                            width: 50,
                            child: LinearProgressIndicator(
                              value: plan['progress'],
                              backgroundColor: Colors.grey.withValues(alpha: 0.1),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                index == 0 ? const Color(0xFFFF7E55) : const Color(0xFF8B78FF),
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (200 + index * 50).ms).slideX();
              }),

              const SizedBox(height: 20),

              // Navigation to Next Screen
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const WorkoutGuidanceDetailScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7E55),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Start Today\'s Workout',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: color.withValues(alpha: 0.8),
          ),
        ),
      ],
    );
  }
}

// Screen 3: Workout Guidance Detail Screen
class WorkoutGuidanceDetailScreen extends StatefulWidget {
  const WorkoutGuidanceDetailScreen({super.key});

  @override
  State<WorkoutGuidanceDetailScreen> createState() => _WorkoutGuidanceDetailScreenState();
}

class _WorkoutGuidanceDetailScreenState extends State<WorkoutGuidanceDetailScreen> {
  final List<Map<String, dynamic>> _exercises = [
    {
      'name': 'Bench Press',
      'sets': '4 sets',
      'reps': '12 reps',
      'rest': '60 sec',
      'completed': false,
    },
    {
      'name': 'Incline Dumbbell Press',
      'sets': '3 sets',
      'reps': '10 reps',
      'rest': '45 sec',
      'completed': false,
    },
    {
      'name': 'Cable Crossovers',
      'sets': '3 sets',
      'reps': '15 reps',
      'rest': '45 sec',
      'completed': false,
    },
    {
      'name': 'Push-ups',
      'sets': '3 sets',
      'reps': '20 reps',
      'rest': '30 sec',
      'completed': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Chest Workout',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.video, size: 20, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Workout Header Card
              Container(
                margin: const EdgeInsets.symmetric(vertical: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFFD4F1F9), const Color(0xFFD9F4FC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFD4F1F9).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Upper Body · Chest',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Chest Development',
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const FaIcon(FontAwesomeIcons.clock, size: 14, color: Colors.black54),
                              const SizedBox(width: 4),
                              Text(
                                '45 mins',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(width: 16),
                              const FaIcon(FontAwesomeIcons.fire, size: 14, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(
                                '350 cal',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: FaIcon(
                          FontAwesomeIcons.dumbbell,
                          size: 40,
                          color: Color(0xFFFF7E55),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(),

              const SizedBox(height: 24),

              // Exercises Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Exercises',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '4 exercises',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              // Exercise List
              ...List.generate(_exercises.length, (index) {
                final exercise = _exercises[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 7),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF7E55).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(
                          child: FaIcon(
                            FontAwesomeIcons.dumbbell,
                            size: 24,
                            color: Color(0xFFFF7E55),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exercise['name'],
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text(
                                  exercise['sets'],
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Container(
                                  width: 4,
                                  height: 4,
                                  decoration: const BoxDecoration(
                                    color: Colors.grey,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  exercise['reps'],
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF8B78FF).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              exercise['rest'],
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                color: const Color(0xFF8B78FF),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Checkbox(
                            value: exercise['completed'],
                            onChanged: (value) {
                              setState(() {
                                exercise['completed'] = value;
                              });
                            },
                            activeColor: const Color(0xFFFF7E55),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (200 + index * 50).ms).slideX();
              }),

              const SizedBox(height: 20),

              // Start Workout Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const NutritionGuidanceDetailScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B78FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Start Workout',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// Screen 4: Nutrition Guidance Detail Screen
class NutritionGuidanceDetailScreen extends StatefulWidget {
  const NutritionGuidanceDetailScreen({super.key});

  @override
  State<NutritionGuidanceDetailScreen> createState() => _NutritionGuidanceDetailScreenState();
}

class _NutritionGuidanceDetailScreenState extends State<NutritionGuidanceDetailScreen> {
  final List<Map<String, dynamic>> _meals = [
    {
      'name': 'Breakfast',
      'time': '8:00 AM',
      'calories': '450 cal',
      'items': 'Oatmeal, Banana, Eggs',
      'completed': true,
    },
    {
      'name': 'Lunch',
      'time': '1:00 PM',
      'calories': '650 cal',
      'items': 'Grilled Chicken, Rice, Veggies',
      'completed': false,
    },
    {
      'name': 'Snack',
      'time': '4:30 PM',
      'calories': '200 cal',
      'items': 'Protein Shake, Apple',
      'completed': false,
    },
    {
      'name': 'Dinner',
      'time': '8:00 PM',
      'calories': '550 cal',
      'items': 'Salmon, Quinoa, Broccoli',
      'completed': false,
    },
    {
      'name': 'Early Morning Snack',
      'time': '6:30 AM',
      'calories': '150 cal',
      'items': 'Almonds, Green Tea',
      'completed': true,
    },
    {
      'name': 'Brunch',
      'time': '10:30 AM',
      'calories': '500 cal',
      'items': 'Avocado Toast, Scrambled Eggs, Orange Juice',
      'completed': false,
    },
    {
      'name': 'Pre-Workout Meal',
      'time': '12:00 PM',
      'calories': '300 cal',
      'items': 'Peanut Butter Sandwich, Banana',
      'completed': false,
    },
    {
      'name': 'Post-Workout Meal',
      'time': '3:00 PM',
      'calories': '400 cal',
      'items': 'Grilled Turkey Wrap, Yogurt',
      'completed': false,
    },
    {
      'name': 'Evening Snack',
      'time': '6:00 PM',
      'calories': '250 cal',
      'items': 'Mixed Nuts, Protein Bar',
      'completed': false,
    },
    {
      'name': 'Late Night Snack',
      'time': '10:30 PM',
      'calories': '180 cal',
      'items': 'Cottage Cheese, Berries',
      'completed': false,
    },
    {
      'name': 'Midnight Meal',
      'time': '12:00 AM',
      'calories': '350 cal',
      'items': 'Whole Wheat Sandwich, Milk',
      'completed': false,
    },
    {
      'name': 'Healthy Dessert',
      'time': '9:00 PM',
      'calories': '220 cal',
      'items': 'Dark Chocolate, Strawberries',
      'completed': false,
    },
    {
      'name': 'Hydration Break',
      'time': '2:30 PM',
      'calories': '50 cal',
      'items': 'Coconut Water, Chia Seeds',
      'completed': true,
    },
    {
      'name': 'Protein Boost',
      'time': '5:30 PM',
      'calories': '300 cal',
      'items': 'Boiled Eggs, Greek Yogurt',
      'completed': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Nutrition Plan',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.utensils, size: 20, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Nutrition Summary Card
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFFE1F0FF), const Color(0xFFE8EAF6)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE1F0FF).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Daily Nutrition',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B78FF).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '1,850 / 2,200 cal',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: const Color(0xFF8B78FF),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildNutrientColumn('Protein', '120g', 0.6, const Color(0xFFFF7E55)),
                        _buildNutrientColumn('Carbs', '200g', 0.7, const Color(0xFF8B78FF)),
                        _buildNutrientColumn('Fats', '45g', 0.5, const Color(0xFF4CAF50)),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(),

              const SizedBox(height: 6),

              // Meals Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Today\'s Meals',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '4 meals',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 1),

              // Meal List
              ...List.generate(_meals.length, (index) {
                final meal = _meals[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 7),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: meal['completed']
                              ? const Color(0xFF4CAF50).withValues(alpha: 0.2)
                              : const Color(0xFFFF7E55).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: FaIcon(
                            index == 0 ? FontAwesomeIcons.breadSlice :
                            index == 1 ? FontAwesomeIcons.bowlFood :
                            index == 2 ? FontAwesomeIcons.appleWhole :
                            FontAwesomeIcons.utensils,
                            size: 24,
                            color: meal['completed']
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFFFF7E55),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  Text(
                                    meal['name'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    meal['time'],
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              meal['items'],
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            meal['calories'],
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: meal['completed']
                                  ? const Color(0xFF4CAF50)
                                  : const Color(0xFFFF7E55),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (!meal['completed'])
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF7E55).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Log',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: const Color(0xFFFF7E55),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (200 + index * 50).ms).slideX();
              }),

              const SizedBox(height: 20),

              // Navigation to Next Screen
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const MealPlanDetailScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'View Meal Plan',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNutrientColumn(String label, String value, double progress, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 60,
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation<Color>(color),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}

// Screen 5: Meal Plan Detail Screen
class MealPlanDetailScreen extends StatefulWidget {
  const MealPlanDetailScreen({super.key});

  @override
  State<MealPlanDetailScreen> createState() => _MealPlanDetailScreenState();
}

class _MealPlanDetailScreenState extends State<MealPlanDetailScreen> {
  final List<Map<String, dynamic>> _weeklyMeals = [
    {'day': 'Monday', 'breakfast': 'Oatmeal', 'lunch': 'Chicken Salad', 'dinner': 'Salmon'},
    {'day': 'Tuesday', 'breakfast': 'Eggs', 'lunch': 'Turkey Wrap', 'dinner': 'Beef Stir-fry'},
    {'day': 'Wednesday', 'breakfast': 'Smoothie', 'lunch': 'Quinoa Bowl', 'dinner': 'Fish Tacos'},
    {'day': 'Thursday', 'breakfast': 'Greek Yogurt', 'lunch': 'Chicken Soup', 'dinner': 'Pasta'},
    {'day': 'Friday', 'breakfast': 'Pancakes', 'lunch': 'Sushi', 'dinner': 'Pizza'},
    {'day': 'Saturday', 'breakfast': 'French Toast', 'lunch': 'Burger', 'dinner': 'Steak'},
    {'day': 'Sunday', 'breakfast': 'Waffles', 'lunch': 'Sandwich', 'dinner': 'Roast Chicken'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Weekly Meal Plan',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.calendar, size: 20, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Meal Plan Summary
              Container(
                margin: const EdgeInsets.symmetric(vertical: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFFF3E5F5), const Color(0xFFFCE4EC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF3E5F5).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'High Protein Plan',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '2,200 calories · 150g protein',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: FaIcon(
                          FontAwesomeIcons.utensils,
                          size: 30,
                          color: Color(0xFF8B78FF),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(),

              const SizedBox(height: 24),

              // Weekly Meals Header
              Text(
                'Weekly Schedule',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              // Weekly Meal Cards
              ...List.generate(_weeklyMeals.length, (index) {
                final meal = _weeklyMeals[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 7),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: index == 0 ? const Color(0xFFFF7E55) : const Color(0xFF8B78FF).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                meal['day'][0],
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: index == 0 ? Colors.white : const Color(0xFF8B78FF),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              meal['day'],
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildMealChip('Breakfast', meal['breakfast']),
                          _buildMealChip('Lunch', meal['lunch']),
                          _buildMealChip('Dinner', meal['dinner']),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (200 + index * 50).ms).slideX();
              }),

              const SizedBox(height: 20),

              // Navigation to Next Screen
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const RecipesManagementDetailScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B78FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Browse Recipes',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMealChip(String meal, String item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            meal,
            style: GoogleFonts.poppins(
              fontSize: 8,
              color: Colors.grey,
            ),
          ),
          Text(
            item,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// Screen 6: Recipes Management Detail Screen
class RecipesManagementDetailScreen extends StatefulWidget {
  const RecipesManagementDetailScreen({super.key});

  @override
  State<RecipesManagementDetailScreen> createState() => _RecipesManagementDetailScreenState();
}

class _RecipesManagementDetailScreenState extends State<RecipesManagementDetailScreen> {
  final List<Map<String, dynamic>> _recipes = [
    {
      'name': 'Grilled Chicken Salad',
      'time': '20 mins',
      'calories': '350 cal',
      'protein': '35g',
      'rating': 4.8,
      'image': 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c',
    },
    {
      'name': 'Protein Pancakes',
      'time': '15 mins',
      'calories': '420 cal',
      'protein': '25g',
      'rating': 4.6,
      'image': 'https://images.unsplash.com/photo-1528207776546-365bb710ee93',
    },
    {
      'name': 'Salmon Bowl',
      'time': '25 mins',
      'calories': '480 cal',
      'protein': '40g',
      'rating': 4.9,
      'image': 'https://images.unsplash.com/photo-1467003909585-2f8a72700288',
    },
    {
      'name': 'Veggie Stir-fry',
      'time': '15 mins',
      'calories': '280 cal',
      'protein': '15g',
      'rating': 4.5,
      'image': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Healthy Recipes',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.bookmark, size: 20, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Search Bar
              Container(
                margin: const EdgeInsets.symmetric(vertical: 7),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search recipes...',
                    hintStyle: GoogleFonts.poppins(color: Colors.grey),
                    border: InputBorder.none,
                    icon: const Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(),

              const SizedBox(height: 16),

              // Categories
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCategoryChip('All', true),
                    _buildCategoryChip('Breakfast', false),
                    _buildCategoryChip('Lunch', false),
                    _buildCategoryChip('Dinner', false),
                    _buildCategoryChip('Snacks', false),
                    _buildCategoryChip('High Protein', false),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Featured Recipe
              Container(
                margin: const EdgeInsets.symmetric(vertical: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [const Color(0xFFFCE4EC), const Color(0xFFFFEBEE)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFCE4EC).withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Recipe of the Day',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Quinoa Buddha Bowl',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const FaIcon(FontAwesomeIcons.clock, size: 12, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                '25 mins',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const FaIcon(FontAwesomeIcons.fire, size: 12, color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(
                                '420 cal',
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.5),
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: FaIcon(
                          FontAwesomeIcons.bowlFood,
                          size: 40,
                          color: Color(0xFFFF7E55),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms).scale(),

              const SizedBox(height: 24),

              // Popular Recipes Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Recipes',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    'View All',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF8B78FF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 16),

              // Recipe Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.9,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                ),
                itemCount: _recipes.length,
                itemBuilder: (context, index) {
                  final recipe = _recipes[index];
                  return Container(
                    margin: const EdgeInsets.all(0),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 80,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF7E55).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Center(
                            child: FaIcon(
                              FontAwesomeIcons.bowlFood,
                              size: 30,
                              color: Color(0xFFFF7E55),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          recipe['name'],
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const FaIcon(FontAwesomeIcons.clock, size: 10, color: Colors.grey),
                            const SizedBox(width: 2),
                            Text(
                              recipe['time'],
                              style: GoogleFonts.poppins(
                                fontSize: 8,
                                color: Colors.grey,
                              ),
                            ),
                            const Spacer(),
                            const FaIcon(FontAwesomeIcons.solidStar, size: 10, color: Colors.amber),
                            const SizedBox(width: 2),
                            Text(
                              recipe['rating'].toString(),
                              style: GoogleFonts.poppins(
                                fontSize: 8,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFF8B78FF).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                recipe['calories'],
                                style: GoogleFonts.poppins(
                                  fontSize: 6,
                                  color: const Color(0xFF8B78FF),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF7E55).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                recipe['protein'],
                                style: GoogleFonts.poppins(
                                  fontSize: 6,
                                  color: const Color(0xFFFF7E55),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: (300 + index * 50).ms).scale();
                },
              ),

              const SizedBox(height: 20),

              // Navigation to AI Chat Screen
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AIChatScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF7E55),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Chat with AI Assistant',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFF7E55) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.transparent : Colors.grey.shade300,
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// Screen 7: AI Chat Screen
class AIChatScreen extends StatefulWidget {
  const AIChatScreen({super.key});

  @override
  State<AIChatScreen> createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Hello! I\'m your AI health assistant. How can I help you today?', 'isUser': false, 'time': '10:00 AM'},
    {'text': 'I need help with my workout plan', 'isUser': true, 'time': '10:01 AM'},
    {'text': 'I can help you with that! What type of workout are you interested in?', 'isUser': false, 'time': '10:01 AM'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFCBEFFF).withValues(alpha: 0.8),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: FaIcon(FontAwesomeIcons.robot, size: 20, color: Colors.black87),
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Assistant',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  'Online',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: message['isUser']
                        ? MainAxisAlignment.end
                        : MainAxisAlignment.start,
                    children: [
                      if (!message['isUser'])
                        Container(
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCBEFFF).withValues(alpha: 0.8),
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: FaIcon(FontAwesomeIcons.robot, size: 14, color: Colors.black87),
                          ),
                        ),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: message['isUser']
                                ? const Color(0xFFFF7E55)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20).copyWith(
                              bottomLeft: message['isUser']
                                  ? const Radius.circular(20)
                                  : const Radius.circular(4),
                              bottomRight: message['isUser']
                                  ? const Radius.circular(4)
                                  : const Radius.circular(20),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                message['text'],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: message['isUser']
                                      ? Colors.white
                                      : Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                message['time'],
                                style: GoogleFonts.poppins(
                                  fontSize: 8,
                                  color: message['isUser']
                                      ? Colors.white.withValues(alpha: 0.7)
                                      : Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (index * 50).ms).slideX();
              },
            ),
          ),

          // Message Input
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: GoogleFonts.poppins(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Color(0xFFFF7E55),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                    onPressed: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          _messages.add({
                            'text': _messageController.text,
                            'isUser': true,
                            'time': 'Just now',
                          });
                          _messageController.clear();
                        });

                        // Simulate AI response
                        Future.delayed(const Duration(seconds: 1), () {
                          setState(() {
                            _messages.add({
                              'text': 'Thanks for your message! I\'ll help you with that.',
                              'isUser': false,
                              'time': 'Just now',
                            });
                          });
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Screen 8: All Suggestions Screen
class AllSuggestionsScreen extends StatelessWidget {
  const AllSuggestionsScreen({super.key});

  final List<Map<String, dynamic>> _allSuggestions = const [
    {'title': 'Workout Guidance', 'count': '12 plans'},
    {'title': 'Nutrition Guidance', 'count': '8 plans'},
    {'title': 'Meal Plan', 'count': '15 plans'},
    {'title': 'Recipes Management', 'count': '24 recipes'},
    {'title': 'Sleep Analysis', 'count': '7 days'},
    {'title': 'Stress Management', 'count': '5 techniques'},
    {'title': 'Hydration Tracker', 'count': '8 tips'},
    {'title': 'Progress Photos', 'count': '12 photos'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'All Suggestions',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ).animate().fadeIn(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Search Bar
              Container(
                margin: const EdgeInsets.symmetric(vertical: 7),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search suggestions...',
                    hintStyle: GoogleFonts.poppins(color: Colors.grey),
                    border: InputBorder.none,
                    icon: const Icon(Icons.search, color: Colors.grey),
                  ),
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(),

              const SizedBox(height: 16),

              // Suggestions Grid
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                ),
                itemCount: _allSuggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = _allSuggestions[index];
                  return GestureDetector(
                    onTap: () {
                      // Navigate to appropriate screen based on selection
                      if (index == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const WorkoutGuidanceDetailScreen()),
                        );
                      } else if (index == 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const NutritionGuidanceDetailScreen()),
                        );
                      } else if (index == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const MealPlanDetailScreen()),
                        );
                      } else if (index == 3) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RecipesManagementDetailScreen()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${suggestion['title']} coming soon!'),
                            duration: const Duration(milliseconds: 500),
                          ),
                        );
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.all(0),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF8B78FF).withValues(alpha: 0.1),
                            const Color(0xFFFF7E55).withValues(alpha: 0.1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(
                            index == 0 ? FontAwesomeIcons.dumbbell :
                            index == 1 ? FontAwesomeIcons.utensils :
                            index == 2 ? FontAwesomeIcons.calendar :
                            index == 3 ? FontAwesomeIcons.book :
                            index == 4 ? FontAwesomeIcons.moon :
                            index == 5 ? FontAwesomeIcons.spa :
                            index == 6 ? FontAwesomeIcons.water :
                            FontAwesomeIcons.camera,
                            size: 30,
                            color: index % 2 == 0
                                ? const Color(0xFFFF7E55)
                                : const Color(0xFF8B78FF),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            suggestion['title'],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            suggestion['count'],
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: (100 + index * 50).ms).scale(),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Back to Home Button
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: Text(
                    'Back to Home',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFFFF7E55),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}