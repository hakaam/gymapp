import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for requested opacity replacement logic
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// CONSTANTS - LIGHT THEME ONLY
// ---------------------------------------------------------------------------

const Color kPrimaryOrange = Color(0xFFF09E47);
const Color kPrimaryPurple = Color(0xFF7B61FF);
const Color kPrimaryBlue = Color(0xFF3D6D92);
const Color kLimeGreen = Color(0xFFD1E15C);
const Color kPrimaryTeal = Color(0xFF00DDB3);

const Color kCardWhite = Colors.white;
const Color kTextBlack = Color(0xFF1E1E1E); // Dark but still light theme text
const Color kTextGrey = Color(0xFF757575);
const Color kTextLightGrey = Color(0xFFBDBDBD);
const Color kBackgroundLight = Color(0xFFF8F9FA); // Very light grey background
const Color kDividerGrey = Color(0xFFEEEEEE);
const Color kShadowLight = Color(0x1A000000); // Very light shadow

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum FitnessGoal {
  loseWeight,
  buildMuscle,
  getFit,
  buildLegs,
  strongArms,
  back,
  muscleHustle,
  shredSprint,
}

// ---------------------------------------------------------------------------
// SCREEN 1: FITNESS GOAL SELECTION - PURE LIGHT THEME
// ---------------------------------------------------------------------------

class TrainerScreen extends StatefulWidget {
  const TrainerScreen({super.key});

  @override
  State<TrainerScreen> createState() => TrainerScreenState();
}

class TrainerScreenState extends State<TrainerScreen> {
  FitnessGoal selectedGoal = FitnessGoal.loseWeight;

  final List<Map<String, dynamic>> goals = [
    {
      'type': FitnessGoal.loseWeight,
      'title': 'Lose Weight',
      'img':
          'https://images.pexels.com/photos/3757334/pexels-photo-3757334.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.buildMuscle,
      'title': 'Build Muscle',
      'img':
          'https://images.pexels.com/photos/1552242/pexels-photo-1552242.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.getFit,
      'title': 'Get Fit',
      'img':
          'https://images.pexels.com/photos/841130/pexels-photo-841130.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.buildLegs,
      'title': 'Build Legs',
      'img':
          'https://images.pexels.com/photos/949126/pexels-photo-949126.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.strongArms,
      'title': 'Strong Arms',
      'img':
          'https://images.pexels.com/photos/2247179/pexels-photo-2247179.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.back,
      'title': 'Back',
      'img':
          'https://images.pexels.com/photos/2261145/pexels-photo-2261145.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.muscleHustle,
      'title': 'Muscle Hustle',
      'img':
          'https://images.pexels.com/photos/1229356/pexels-photo-1229356.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
    {
      'type': FitnessGoal.shredSprint,
      'title': 'Shred Sprint',
      'img':
          'https://images.pexels.com/photos/3760263/pexels-photo-3760263.jpeg?auto=compress&cs=tinysrgb&w=200',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),

        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          title: Text(
            "Trainer",
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: kTextBlack,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: kTextBlack),
              onPressed: () => Navigator.maybePop(context),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 10),
            Text(
              "What's your fitness goal?",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: kTextBlack,
              ),
              textAlign: TextAlign.center,
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
            const SizedBox(height: 10),
            _buildGoalsGrid(),
            const SizedBox(height: 10),
            _buildNextButton(),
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
            color: kShadowLight,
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
                  "Hi, Alex!",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kTextBlack,
                  ),
                ),
                Text(
                  "Let's find your perfect trainer",
                  style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kPrimaryOrange.withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.fitness_center,
              color: kPrimaryOrange,
              size: 20,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildGoalsGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: goals.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        final goal = goals[index];
        bool isSelected = selectedGoal == goal['type'];
        return GestureDetector(
          onTap: () => setState(() => selectedGoal = goal['type']),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: NetworkImage(goal['img']),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      if (isSelected)
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: kPrimaryOrange.withAlpha(
                              _alphaFromOpacity(0.6),
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: kCardWhite,
                            size: 30,
                          ),
                        ).animate().scale(duration: 300.ms),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    goal['title'],
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? kPrimaryOrange : kTextBlack,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
        ).animate().fadeIn(delay: (100 * index).ms).scale();
      },
    );
  }

  Widget _buildNextButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryOrange,
          foregroundColor: kCardWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 0,
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TrainerListScreen()),
          );
        },
        child: Text(
          "NEXT",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: TRAINER LIST - PURE LIGHT THEME
// ---------------------------------------------------------------------------

class TrainerListScreen extends StatefulWidget {
  const TrainerListScreen({super.key});

  @override
  State<TrainerListScreen> createState() => _TrainerListScreenState();
}

class _TrainerListScreenState extends State<TrainerListScreen> {
  String selectedFilter = "All";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: IconButton(
            icon: const Icon(Icons.chevron_left, color: kTextGrey),
            onPressed: () => Navigator.pop(context),
          ).animate().fadeIn(),
          title: Text(
            "Trainer",
            style: GoogleFonts.poppins(
              color: kTextBlack,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ).animate().fadeIn().slideY(begin: -0.2),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.filter_list, color: kTextBlack),
              onPressed: () {},
            ).animate().fadeIn(delay: 200.ms),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildFilterChips(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(6),
              itemCount: 8,
              itemBuilder: (context, index) {
                return TrainerCard(
                  index: index,
                ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    final filters = ["All", "Tonning", "Nutrition", "Yoga", "HIIT"];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedFilter == filters[index];
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = filters[index];
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? kPrimaryOrange : kCardWhite,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? Colors.transparent : kTextLightGrey,
                ),
              ),
              child: Center(
                child: Text(
                  filters[index],
                  style: GoogleFonts.poppins(
                    color: isSelected ? kCardWhite : kTextBlack,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class TrainerCard extends StatelessWidget {
  final int index;
  const TrainerCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final names = [
      "Brie Larson",
      "Thomas Carter",
      "Carlie Edwards",
      "Eden Lloyd",
      "Jayden Lewis",
      "Sasha Harrison",
      "Mike Chen",
      "Emma Watson",
    ];
    final specialties = [
      ["TONNING", "NUTRITION"],
      ["HIIT", "STRENGTH"],
      ["YOGA", "FLEXIBILITY"],
      ["NUTRITION", "WEIGHT LOSS"],
      ["TONNING", "CARDIO"],
      ["STRENGTH", "HIIT"],
      ["YOGA", "MEDITATION"],
      ["NUTRITION", "TONNING"],
    ];

    final bool isBestMatch = index == 0 || index == 3 || index == 5;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const WorkoutPlayerScreen()),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: kShadowLight, blurRadius: 10)],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                "https://plus.unsplash.com/premium_photo-1679635697736-6732b2b266e7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D/${index % 2 == 0 ? 'women' : 'men'}/${11 + index}.jpg",
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        names[index % names.length],
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: kTextBlack,
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (isBestMatch)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: kPrimaryPurple,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            "Best Match",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      Text(
                        " 4.9 ",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: kTextBlack,
                        ),
                      ),
                      Text(
                        " • Exp: 5 years",
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: kTextGrey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: specialties[index % specialties.length]
                        .map(
                          (tag) => Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: _tag(tag),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: kTextGrey),
          ],
        ),
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: kPrimaryOrange.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 9,
          fontWeight: FontWeight.bold,
          color: kPrimaryOrange,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT PLAYER - PURE LIGHT THEME (No dark elements)
// ---------------------------------------------------------------------------

class WorkoutPlayerScreen extends StatefulWidget {
  const WorkoutPlayerScreen({super.key});

  @override
  State<WorkoutPlayerScreen> createState() => _WorkoutPlayerScreenState();
}

class _WorkoutPlayerScreenState extends State<WorkoutPlayerScreen> {
  bool isPlaying = true;
  int timerSeconds = 120; // 2 minutes
  int currentReps = 25;
  final int totalReps = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      body: Stack(
        children: [
          // Background Workout Image - Light overlay only
          Positioned.fill(
            child: Image.network(
              "https://images.pexels.com/photos/1552242/pexels-photo-1552242.jpeg?auto=compress&cs=tinysrgb&w=800",
              fit: BoxFit.cover,
            ).animate().fadeIn(duration: 800.ms),
          ),
          // Light gradient overlay - no dark elements
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withAlpha(_alphaFromOpacity(0.1)),
                    Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                  ],
                ),
              ),
            ),
          ),
          // Timer Top Info - Light theme
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: kCardWhite,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: kShadowLight, blurRadius: 10),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.chevron_left,
                            color: kTextBlack,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: kPrimaryOrange,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(color: kShadowLight, blurRadius: 5),
                          ],
                        ),
                        child: Text(
                          "$currentReps/$totalReps",
                          style: GoogleFonts.poppins(
                            color: kCardWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn().slideY(begin: -0.5),
                  const SizedBox(height: 60),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: kCardWhite.withAlpha(_alphaFromOpacity(0.9)),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(color: kShadowLight, blurRadius: 20),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          _formatTime(timerSeconds),
                          style: GoogleFonts.poppins(
                            fontSize: 60,
                            fontWeight: FontWeight.bold,
                            color: kTextBlack,
                          ),
                        ),
                        Text(
                          "x$totalReps Climbers",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            color: kTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ].animate(interval: 200.ms).fadeIn().scale(),
              ),
            ),
          ),
          // Bottom Player UI - Pure light theme
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kCardWhite,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: kShadowLight,
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Workout Info
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          "https://images.pexels.com/photos/1389429/pexels-photo-1389429.jpeg?w=100",
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Climbers Exercise",
                              style: GoogleFonts.poppins(
                                color: kTextBlack,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              "Mountain Climbers",
                              style: GoogleFonts.poppins(
                                color: kTextGrey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: kPrimaryTeal.withAlpha(_alphaFromOpacity(0.1)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          "ACTIVE",
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: kPrimaryTeal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: kDividerGrey, height: 24),
                  // Music Player - Light theme
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          "https://images.pexels.com/photos/1389429/pexels-photo-1389429.jpeg?w=100",
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Counting Stars",
                              style: GoogleFonts.poppins(
                                color: kTextBlack,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            Text(
                              "Onerepublic",
                              style: GoogleFonts.poppins(
                                color: kTextGrey,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: kCardWhite,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: kShadowLight, blurRadius: 5),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.skip_previous,
                            color: kTextBlack,
                            size: 20,
                          ),
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: kPrimaryOrange,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: kPrimaryOrange.withAlpha(
                                    _alphaFromOpacity(0.3),
                                  ),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: Icon(
                              isPlaying ? Icons.pause : Icons.play_arrow,
                              color: kCardWhite,
                              size: 22,
                            ),
                          )
                          .animate(
                            onPlay: (c) =>
                                isPlaying ? c.repeat(reverse: true) : null,
                          )
                          .scale(
                            begin: const Offset(1, 1),
                            end: const Offset(1.1, 1.1),
                            duration: 2.seconds,
                          ),
                      const SizedBox(width: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: kCardWhite,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(color: kShadowLight, blurRadius: 5),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.skip_next,
                            color: kTextBlack,
                            size: 20,
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 1, duration: 600.ms),
          ),
        ],
      ),
    );
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return "${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}";
  }
}

// ---------------------------------------------------------------------------
// ADDITIONAL LIGHT THEME SCREEN: WORKOUT COMPLETION (Optional)
// ---------------------------------------------------------------------------

class WorkoutCompletionScreen extends StatelessWidget {
  const WorkoutCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: kTextBlack),
          onPressed: () =>
              Navigator.popUntil(context, (route) => route.isFirst),
        ).animate().fadeIn(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            const SizedBox(height: 40),
            _buildCelebration(),
            const SizedBox(height: 30),
            _buildStatsCard(),
            const SizedBox(height: 24),
            _buildAchievementCard(),
            const SizedBox(height: 30),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildCelebration() {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: kPrimaryOrange.withAlpha(_alphaFromOpacity(0.1)),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: kPrimaryOrange,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.emoji_events,
                color: kCardWhite,
                size: 40,
              ),
            ),
          ),
        ).animate().scale(delay: 200.ms).shake(),
        const SizedBox(height: 20),
        Text(
          "Workout Complete!",
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 400.ms),
        const SizedBox(height: 8),
        Text(
          "Great job! You've completed today's session",
          style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
        ).animate().fadeIn(delay: 500.ms),
      ],
    );
  }

  Widget _buildStatsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: kShadowLight, blurRadius: 20)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _completionStat("Duration", "20:15", "min"),
              _completionStat("Calories", "145", "kcal"),
              _completionStat("Exercises", "8", "done"),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: kDividerGrey),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total Score",
                style: GoogleFonts.poppins(fontSize: 16, color: kTextGrey),
              ),
              Row(
                children: [
                  Text(
                    "450",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryBlue,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    "pts",
                    style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1);
  }

  Widget _completionStat(String label, String value, String unit) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ),
        Row(
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
            ),
            const SizedBox(width: 2),
            Text(
              unit,
              style: GoogleFonts.poppins(fontSize: 9, color: kTextGrey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAchievementCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            kPrimaryBlue,
            kPrimaryBlue.withAlpha(_alphaFromOpacity(0.7)),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: kShadowLight, blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kLimeGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.military_tech, color: kTextBlack, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "New Achievement!",
                  style: GoogleFonts.poppins(
                    color: kCardWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Consistency Badge - 7 day streak",
                  style: GoogleFonts.poppins(
                    color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 700.ms).scale();
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TrainerScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryOrange,
              foregroundColor: kCardWhite,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 0,
            ),
            child: Text(
              "Next Workout",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          child: Text(
            "Back to Home",
            style: GoogleFonts.poppins(color: kTextGrey, fontSize: 14),
          ),
        ),
      ],
    ).animate().fadeIn(delay: 800.ms);
  }
}
