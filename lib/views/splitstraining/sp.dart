import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// CONSTANTS
// ---------------------------------------------------------------------------

const Color kPrimaryBlue = Color(0xFF3D6D92);
const Color kLimeGreen = Color(0xFFD1E15C);
const Color kLightBg = Color(0xFFF4F7F9);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum WorkoutCategory { splits, stretching, power }
enum WorkoutLevel { beginner, intermediate, advanced }

// ---------------------------------------------------------------------------
// SCREEN 1: SPLITS TRAINING
// ---------------------------------------------------------------------------

class SplitsTrainingScreen extends StatefulWidget {
  const SplitsTrainingScreen({super.key});

  @override
  State<SplitsTrainingScreen> createState() => _SplitsTrainingScreenState();
}

class _SplitsTrainingScreenState extends State<SplitsTrainingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kLightBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: kCardWhite,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 10,
                )
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: kTextBlack, size: 20),
              onPressed: () => Navigator.maybePop(context),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms).scale(delay: 100.ms),
        title: Text(
          "Splits Training",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: const NetworkImage("https://randomuser.me/api/portraits/women/44.jpg"),
            ).animate().scale(delay: 200.ms),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                _buildHeroSection(),
                const SizedBox(height: 4),
                _buildWorkoutInfo(),
                const SizedBox(height: 1),
                _buildWorkoutSets(),
                const SizedBox(height: 100),
              ],
            ),
          ),
          _buildBottomButton(context),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 380,
      width: double.infinity,
      child: Stack(
        children: [
          // Main Image
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.network(
                'https://plus.unsplash.com/premium_photo-1661402320547-010557a61a8b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                fit: BoxFit.cover,
              ).animate().fadeIn(duration: 800.ms).scale(begin: const Offset(1.1, 1.1)),
            ),
          ),
          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withAlpha(_alphaFromOpacity(0.6)),
                  ],
                ),
              ),
            ),
          ),
          // Title Overlay
          Positioned(
            bottom: 20,
            left: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Full Body Split",
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: kCardWhite,
                  ),
                ),
                Text(
                  "Intermediate • 3 sets",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)),
                  ),
                ),
              ],
            ),
          ),
          // Floating Badges
          Positioned(
            top: 100,
            left: 30,
            child: _buildFloatingBadge(
              icon: FontAwesomeIcons.fire,
              label: "33 Kcal",
              color: kPrimaryBlue,
            ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.5),
          ),
          Positioned(
            top: 200,
            left: 20,
            child: _buildFloatingBadge(
              icon: FontAwesomeIcons.clock,
              label: "20 min",
              color: kPrimaryBlue,
            ).animate().fadeIn(delay: 600.ms).slideX(begin: -0.5),
          ),
          // Level Badge
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: kLimeGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Beginner Friendly",
                style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _infoItem("Exercises", "8"),
          _infoItem("Sets", "3"),
          _infoItem("Rest", "45s"),
          _infoItem("Total", "20 min"),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1);
  }

  Widget _infoItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryBlue),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
        ),
      ],
    );
  }

  Widget _buildWorkoutSets() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      decoration: BoxDecoration(
        color: kPrimaryBlue.withAlpha(_alphaFromOpacity(0.05)),
        borderRadius: BorderRadius.circular(35),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Set I • Repeat 3 Times",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: kTextBlack,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: kLimeGreen,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "3/8 completed",
                      style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 700.ms),
            ),
          ),

          _buildWorkoutCard(
            title: "Arm Scissors",
            kcal: "3 kcal",
            time: "20 sec",
            reps: "1 rep",
            imageUrl: "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=200",
            delay: 800,
            isCompleted: true,
          ),

          _buildWorkoutCard(
            title: "Tabletop Arm Raises",
            kcal: "5 kcal",
            time: "30 sec",
            reps: "12 reps",
            imageUrl: "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=200",
            delay: 900,
            isCompleted: false,
          ),

          _buildWorkoutCard(
            title: "Leg Raises",
            kcal: "4 kcal",
            time: "25 sec",
            reps: "10 reps",
            imageUrl: "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=200",
             delay: 1000,
            isCompleted: false,
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.3);
  }

  Widget _buildFloatingBadge({required IconData icon, required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: color.withAlpha(_alphaFromOpacity(0.8)),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kCardWhite.withAlpha(_alphaFromOpacity(0.3))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.1)),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(icon, size: 14, color: kCardWhite),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.poppins(color: kCardWhite, fontWeight: FontWeight.w600, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutCard({
    required String title,
    required String kcal,
    required String time,
    required String reps,
    required String imageUrl,
    required int delay,
    required bool isCompleted,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WorkoutDetailScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kCardWhite.withAlpha(_alphaFromOpacity(0.9)),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: kCardWhite.withAlpha(_alphaFromOpacity(0.2))),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.02)),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    imageUrl,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
                if (isCompleted)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: kLimeGreen.withAlpha(_alphaFromOpacity(0.3)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(Icons.check_circle, color: Colors.green, size: 24),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kTextBlack,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _miniBadge(FontAwesomeIcons.fire, kcal, Colors.orange),
                        const SizedBox(width: 8),
                        _miniBadge(FontAwesomeIcons.clock, time, kPrimaryBlue),
                        const SizedBox(width: 8),
                        _miniBadge(FontAwesomeIcons.rotate, reps, Colors.purple),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                color: isCompleted ? Colors.green : kTextGrey,
                size: 22,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1);
  }

  Widget _miniBadge(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          FaIcon(icon, size: 10, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.poppins(fontSize: 10, color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomButton(BuildContext context) {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: SizedBox(
        height: 60,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kLimeGreen,
            foregroundColor: kTextBlack,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WorkoutDetailScreen()),
            );
          },
          child: Text(
            "Start Workout",
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ).animate().fadeIn(delay: 1.seconds).slideY(begin: 1.0),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: WORKOUT DETAIL SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailScreen extends StatefulWidget {
  const WorkoutDetailScreen({super.key});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  int currentExercise = 0;
  int timeRemaining = 20; // seconds

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kLightBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Arm Scissors",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: kTextBlack),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildExerciseVideo(),
            const SizedBox(height: 20),
            _buildExerciseInfo(),
            const SizedBox(height: 24),
            _buildTimerCard(),
            const SizedBox(height: 24),
            _buildInstructions(),
            const SizedBox(height: 24),
            _buildNextExercise(),
          ],
        ),
      ),
    );
  }

  Widget _buildExerciseVideo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: const DecorationImage(
          image: NetworkImage(
              'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000&auto=format&fit=crop'
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: Colors.black.withAlpha(_alphaFromOpacity(0.3)),
            ),
          ),
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: kLimeGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow, color: kTextBlack, size: 30),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).scale();
  }

  Widget _buildExerciseInfo() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Arm Scissors",
                  style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
                const SizedBox(height: 4),
                Text(
                  "Exercise 2 of 8",
                  style: GoogleFonts.poppins(fontSize: 14, color: kPrimaryBlue),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kLimeGreen.withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.fitness_center, color: kLimeGreen, size: 24),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1);
  }

  Widget _buildTimerCard() {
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
                "Time Remaining",
                style: GoogleFonts.poppins(color: kCardWhite, fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: kLimeGreen,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "20 sec",
                  style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: 0.4,
            backgroundColor: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
            valueColor: AlwaysStoppedAnimation<Color>(kLimeGreen),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _timerButton(Icons.pause, "Pause"),
              _timerButton(Icons.replay, "Restart"),
              _timerButton(Icons.skip_next, "Skip"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _timerButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: kCardWhite, size: 20),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.poppins(color: kCardWhite, fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildInstructions() {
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
            "Instructions",
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 12),
          _instructionItem(1, "Stand with feet shoulder-width apart"),
          _instructionItem(2, "Extend arms straight out to sides"),
          _instructionItem(3, "Cross arms in front of chest alternately"),
          _instructionItem(4, "Keep core engaged throughout"),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms);
  }

  Widget _instructionItem(int number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: kPrimaryBlue.withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "$number",
                style: GoogleFonts.poppins(fontSize: 11, color: kPrimaryBlue, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextExercise() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: kLimeGreen.withAlpha(_alphaFromOpacity(0.3))),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=200',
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
                  "Next: Tabletop Arm Raises",
                  style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600, color: kTextBlack),
                ),
                Text(
                  "30 sec • 12 reps",
                  style: GoogleFonts.poppins(fontSize: 11, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kLimeGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_forward, color: kTextBlack, size: 18),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT COMPLETION SCREEN
// ---------------------------------------------------------------------------

class WorkoutCompletionScreen extends StatefulWidget {
  const WorkoutCompletionScreen({super.key});

  @override
  State<WorkoutCompletionScreen> createState() => _WorkoutCompletionScreenState();
}

class _WorkoutCompletionScreenState extends State<WorkoutCompletionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kLightBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: kTextBlack),
          onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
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
            color: kLimeGreen.withAlpha(_alphaFromOpacity(0.2)),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: kLimeGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.emoji_events, color: kTextBlack, size: 40),
            ),
          ),
        ).animate().scale(delay: 200.ms).shake(),
        const SizedBox(height: 20),
        Text(
          "Workout Complete!",
          style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: kTextBlack),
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
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 20,
          ),
        ],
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
          const Divider(),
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
                    style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: kPrimaryBlue),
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
          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: kTextBlack),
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
          colors: [kPrimaryBlue, kPrimaryBlue.withAlpha(_alphaFromOpacity(0.7))],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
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
                  style: GoogleFonts.poppins(color: kCardWhite, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Consistency Badge - 7 day streak",
                  style: GoogleFonts.poppins(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 12),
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
                MaterialPageRoute(builder: (context) => const SplitsTrainingScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: kLimeGreen,
              foregroundColor: kTextBlack,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              "Next Workout",
              style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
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