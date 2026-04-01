import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for requested opacity logic
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// ENUMS & MODELS
// ---------------------------------------------------------------------------

enum WorkoutItemStatus { completed, active, pending }

class Workout {
  final String title;
  final String imageUrl;
  final String duration;
  final String reps;
  final WorkoutItemStatus status;

  Workout({
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.reps,
    required this.status,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: HOME ROUTINE
// ---------------------------------------------------------------------------

class HomeRoutineScreen extends StatefulWidget {
  const HomeRoutineScreen({super.key});

  @override
  State<HomeRoutineScreen> createState() => HomeRoutineScreenState();
}

class HomeRoutineScreenState extends State<HomeRoutineScreen> {
  final List<Workout> _workouts = [
    Workout(
      title: "Reverse Lunges",
      imageUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "30 sec",
      reps: "3 reps",
      status: WorkoutItemStatus.completed,
    ),
    Workout(
      title: "Push-Up",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "45 sec",
      reps: "3 reps",
      status: WorkoutItemStatus.active,
    ),
    Workout(
      title: "Plank",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663127710106-786eb7c45433?q=80&w=1427&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "60 sec",
      reps: "1 rep",
      status: WorkoutItemStatus.pending,
    ),
    Workout(
      title: "Squat",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "40 sec",
      reps: "3 reps",
      status: WorkoutItemStatus.pending,
    ), Workout(
      title: "Reverse Lunges",
      imageUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "30 sec",
      reps: "3 reps",
      status: WorkoutItemStatus.completed,
    ),
    Workout(
      title: "Push-Up",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "45 sec",
      reps: "3 reps",
      status: WorkoutItemStatus.active,
    ),
    Workout(
      title: "Plank",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663127710106-786eb7c45433?q=80&w=1427&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "60 sec",
      reps: "1 rep",
      status: WorkoutItemStatus.pending,
    ),
    Workout(
      title: "Squat",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      duration: "40 sec",
      reps: "3 reps",
      status: WorkoutItemStatus.pending,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: BackButton(),
        title: Text(
          "Home Routine",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E272E),
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),

      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0), // Screen padding 14
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Text(
                  "Great start! Complete your home routine!",
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ).animate().fadeIn(delay: 300.ms),
              const SizedBox(height: 7),

              // Timeline and List Area
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Vertical Timeline Indicator
                  _buildTimelineColumn().animate().fadeIn(delay: 400.ms),
                  const SizedBox(width: 8),
                  // Workout Cards List
                  Expanded(
                    child: Column(
                      children: List.generate(_workouts.length, (index) {
                        return _buildWorkoutCard(
                          context,
                          workout: _workouts[index],
                          index: index,
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimelineColumn() {
    return Column(
      children: [
        const SizedBox(height: 40),
        _timelineNode(WorkoutItemStatus.completed),
        _timelineConnector(),
        _timelineNode(WorkoutItemStatus.active),
        _timelineConnector(),
        _timelineNode(WorkoutItemStatus.pending),
        _timelineConnector(),
        _timelineNode(WorkoutItemStatus.pending),
      ],
    );
  }

  Widget _timelineNode(WorkoutItemStatus status) {
    Color color;
    Widget? icon;
    if (status == WorkoutItemStatus.completed) {
      color = const Color(0xFF2ECC71);
      icon = const Icon(Icons.check, size: 10, color: Colors.white);
    } else if (status == WorkoutItemStatus.active) {
      color = const Color(0xFF3498DB);
      icon = Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      );
    } else {
      color = Colors.grey.withAlpha(_alphaFromOpacity(0.3));
    }

    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Center(child: icon),
    );
  }

  Widget _timelineConnector() {
    return Container(
      width: 2,
      height: 100, // Adjusted height to match card spacing
      color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
    );
  }

  Widget _buildWorkoutCard(BuildContext context, {required Workout workout, required int index}) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ExerciseDetailScreen(workout: workout)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 7), // Margin 7
        padding: const EdgeInsets.all(9), // Padding 9+
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: workout.status == WorkoutItemStatus.active
              ? Border.all(color: const Color(0xFF3498DB), width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.04)),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(workout.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(workout.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const FaIcon(FontAwesomeIcons.clock, size: 12, color: Color(0xFF2ECC71)),
                      const SizedBox(width: 4),
                      Text(workout.duration, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[600])),
                      const SizedBox(width: 12),
                      const FaIcon(FontAwesomeIcons.arrowsRotate, size: 12, color: Color(0xFF2ECC71)),
                      const SizedBox(width: 4),
                      Text(workout.reps, style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[600])),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        workout.status == WorkoutItemStatus.completed ? "Completed" : "Start",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: workout.status == WorkoutItemStatus.completed ? const Color(0xFF2ECC71) : Colors.grey[500],
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.chevron_right, color: Colors.grey, size: 16),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1, end: 0),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: EXERCISE DETAIL / TIMER
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatelessWidget {
  final Workout workout;

  const ExerciseDetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn().scale(),
        title: Text(
          workout.title,
          style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold),
        ).animate().fadeIn(delay: 100.ms),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.black),
            onPressed: () {},
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14), // Screen padding 14
        child: Column(
          children: [
            // Info Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      workout.imageUrl,
                      width: 100,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const FaIcon(FontAwesomeIcons.arrowsRotate, size: 12, color: Color(0xFF2ECC71)),
                            const SizedBox(width: 6),
                            Text(workout.reps, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          "Step one leg back and lower your body until both knees are bent at 90 degrees. Push through the front foot.",
                          style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey[700], height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.1),

            const SizedBox(height: 40),

            // Main Timer Widget
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 250,
                  child: CircularProgressIndicator(
                    value: 0.7,
                    strokeWidth: 15,
                    backgroundColor: const Color(0xFF3498DB).withAlpha(_alphaFromOpacity(0.1)),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3498DB)),
                    strokeCap: StrokeCap.round,
                  ),
                ).animate().rotate(duration: 2.seconds),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "00:20",
                      style: GoogleFonts.poppins(fontSize: 54, fontWeight: FontWeight.bold, color: const Color(0xFF2C3E50)),
                    ).animate().scale(delay: 300.ms),
                    Text(
                      "Keep it up!",
                      style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[500]),
                    ).animate().fadeIn(delay: 500.ms),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Rest Info
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF3498DB).withAlpha(_alphaFromOpacity(0.1)),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.timer_outlined, color: Color(0xFF3498DB), size: 20),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("15 sec", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: const Color(0xFF3498DB))),
                      Text("Rest Time", style: GoogleFonts.poppins(fontSize: 10, color: const Color(0xFF3498DB))),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 600.ms),

            const SizedBox(height: 50),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF3498DB),
                          elevation: 0,
                          side: const BorderSide(color: Color(0xFF3498DB), width: 2),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Text("Skip", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SizedBox(
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const WorkoutCompleteScreen()),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3498DB),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Pause", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                            const SizedBox(width: 8),
                            const Icon(Icons.pause, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().scale(delay: 700.ms, curve: Curves.elasticOut),

            const SizedBox(height: 30),

            // Bottom Advice Box
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.withAlpha(_alphaFromOpacity(0.05)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Exhale as you press, inhale as you return.\nYou're doing great — keep it going!",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[700], fontStyle: FontStyle.italic, height: 1.5),
              ),
            ).animate().fadeIn(delay: 900.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT COMPLETE
// ---------------------------------------------------------------------------

class WorkoutCompleteScreen extends StatelessWidget {
  const WorkoutCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Container(
              height: 120,
              width: 120,
              decoration: const BoxDecoration(
                color: Color(0xFF2ECC71),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Color(0x332ECC71), blurRadius: 20, spreadRadius: 10),
                ],
              ),
              child: const Icon(Icons.check, color: Colors.white, size: 60),
            ).animate().scale(curve: Curves.elasticOut, duration: 800.ms),

            const SizedBox(height: 40),

            Text(
              "Workout Complete!",
              style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF2C3E50)),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),

            const SizedBox(height: 16),

            Text(
              "You crushed your home routine today.\nKeep this momentum going!",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
            ).animate().fadeIn(delay: 500.ms),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _statItem("15", "Min"),
                _divider(),
                _statItem("120", "Kcal"),
                _divider(),
                _statItem("4", "Exercises"),
              ],
            ).animate().fadeIn(delay: 700.ms),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2C3E50),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text("Back to Home", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ).animate().fadeIn(delay: 900.ms),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String val, String label) {
    return Column(
      children: [
        Text(val, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF2C3E50))),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _divider() {
    return Container(
      height: 40,
      width: 1,
      color: Colors.grey.withAlpha(_alphaFromOpacity(0.2)),
    );
  }
}