import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Exercise model
class Exercise {
  final String name;
  final String sets;
  final String reps;
  final String muscles;
  final String imageUrl;
  final String description;
  final int durationSeconds;
  final int totalExercises;
  final int currentIndex;

  Exercise({
    required this.name,
    required this.sets,
    required this.reps,
    required this.muscles,
    required this.imageUrl,
    this.description = "Get into position with proper form. Keep your core engaged throughout the movement. Control the tempo and breathe steadily.",
    this.durationSeconds = 45,
    this.totalExercises = 15,
    this.currentIndex = 4,
  });
}

// Workout model
class Workout {
  final String name;
  final String day;
  final String date;
  final int completedExercises;
  final int totalExercises;
  final int sets;
  final int reps;
  final String status;
  final List<Exercise> exercises;

  Workout({
    required this.name,
    required this.day,
    required this.date,
    required this.completedExercises,
    required this.totalExercises,
    required this.sets,
    required this.reps,
    required this.status,
    required this.exercises,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: WORKOUT LIST (Lower Body Power)
// ---------------------------------------------------------------------------

class LowerBodyPower extends StatelessWidget {
   LowerBodyPower({super.key});

  final List<Exercise> exercises =  [
    Exercise(
      name: 'Push-ups',
      sets: '3',
      reps: '60',
      muscles: 'Chest, Core, Legs',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      description: 'Get into a high plank position with hands slightly wider than shoulders. Lower your chest towards the floor by bending your elbows.',
    ),
    Exercise(
      name: 'Pull-ups',
      sets: '3',
      reps: '40',
      muscles: 'Back, Biceps',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ),
    Exercise(
      name: 'Dips',
      sets: '3',
      reps: '45',
      muscles: 'Triceps, Chest',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1663133414797-bf81461b5daa?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ),
    Exercise(
      name: 'Plank Shoulder',
      sets: '3',
      reps: '50',
      muscles: 'Core, Shoulders',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1663133674307-1b1fb00d40b6?q=80&w=1809&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ),
    Exercise(
      name: 'Squats',
      sets: '4',
      reps: '60',
      muscles: 'Quadriceps, Glutes',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1663127741537-a300751dfa8c?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ),
    Exercise(
      name: 'Lunges',
      sets: '3',
      reps: '40',
      muscles: 'Legs, Glutes',
      imageUrl: 'https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: BackButton().animate().scale(delay: 100.ms),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Lower Body power',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black),
            ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),
            const Text(
              'Tuesday, 12 Aug',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.blue.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text('Scheduled', style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ).animate().scale(delay: 200.ms),
          IconButton(
            icon: const Icon(FontAwesomeIcons.calendar, color: Colors.grey),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const WorkoutCalendarScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            // Stats Bar
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WorkoutStatsScreen()),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _statItem('0/${exercises.length}', 'Exercises'),
                    Container(height: 30, width: 1, color: Colors.grey.withAlpha(_alphaFromOpacity(0.2))),
                    _statItem('${exercises.length * 3}', 'Sets'),
                    Container(height: 30, width: 1, color: Colors.grey.withAlpha(_alphaFromOpacity(0.2))),
                    _statItem('${exercises.fold(0, (sum, e) => sum + int.parse(e.reps))}', 'Reps'),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
            ),

            const SizedBox(height: 3),

            // Exercise Cards
            ...List.generate(exercises.length, (index) {
              final exercise = exercises[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExerciseDetailScreen(
                        exercise: exercise,
                        currentIndex: index + 1,
                        totalExercises: exercises.length,
                      ),
                    ),
                  );
                },
                child: _buildExerciseCard(exercise, index + 1),
              );
            }),

            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow[700],
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const WorkoutChatScreen()),
          );
        },
        child: const Icon(FontAwesomeIcons.commentDots, color: Colors.black),
      ).animate().scale(delay: 800.ms),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow[700],
            minimumSize: const Size(double.infinity, 55),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ExerciseDetailScreen(
                  exercise: exercises.first,
                  currentIndex: 1,
                  totalExercises: exercises.length,
                ),
              ),
            );
          },
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(FontAwesomeIcons.play, size: 16, color: Colors.black),
              SizedBox(width: 10),
              Text('Start Workout', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ).animate().slideY(begin: 1, duration: 500.ms),
    );
  }

  Widget _statItem(String val, String label) {
    return Column(
      children: [
        Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildExerciseCard(Exercise exercise, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.04)), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(exercise.imageUrl, width: 90, height: 75, fit: BoxFit.cover),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${exercise.sets} sets | ${exercise.reps} reps',
                  style: const TextStyle(color: Colors.orangeAccent, fontSize: 10, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  exercise.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black),
                ),
                const SizedBox(height: 4),
                Text(
                  exercise.muscles,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
              shape: BoxShape.circle,
            ),
            child: const Icon(FontAwesomeIcons.chevronRight, color: Colors.grey, size: 14),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (100 * index).ms).slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: EXERCISE DETAIL
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatefulWidget {
  final Exercise exercise;
  final int currentIndex;
  final int totalExercises;

  const ExerciseDetailScreen({
    super.key,
    required this.exercise,
    required this.currentIndex,
    required this.totalExercises,
  });

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  bool _isPaused = false;
  int _seconds = 45;

  @override
  void initState() {
    super.initState();
    _seconds = widget.exercise.durationSeconds;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                blurRadius: 10,
              )
            ],
          ),
          child: IconButton(
            icon: const Icon(FontAwesomeIcons.chevronLeft, color: Colors.orangeAccent, size: 16),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        centerTitle: true,
        title: Text(widget.exercise.name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          PopupMenuButton(
            icon: const Icon(FontAwesomeIcons.ellipsis, color: Colors.black, size: 16),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'share',
                child: Row(
                  children: [Icon(Icons.share, size: 16), SizedBox(width: 8), Text('Share')],
                ),
              ),
              const PopupMenuItem(
                value: 'save',
                child: Row(
                  children: [Icon(Icons.bookmark, size: 16), SizedBox(width: 8), Text('Save')],
                ),
              ),
              const PopupMenuItem(
                value: 'report',
                child: Row(
                  children: [Icon(Icons.flag, size: 16), SizedBox(width: 8), Text('Report')],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timer Card
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.03)), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _isPaused = !_isPaused;
                          });
                        },
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.orangeAccent.withAlpha(_alphaFromOpacity(0.2)),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(_isPaused ? FontAwesomeIcons.play : FontAwesomeIcons.pause, size: 12, color: Colors.orangeAccent),
                            ),
                            const SizedBox(width: 8),
                            Text(_isPaused ? 'Resume' : 'Pause', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (widget.currentIndex < widget.totalExercises) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ExerciseCompleteScreen(
                                  exercise: widget.exercise,
                                  nextExerciseIndex: widget.currentIndex + 1,
                                  totalExercises: widget.totalExercises,
                                ),
                              ),
                            );
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.yellow[700],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(FontAwesomeIcons.check, size: 10, color: Colors.black),
                              SizedBox(width: 6),
                              Text('Complete', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ).animate().scale(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 7),
                  Text(
                    '00:${_seconds.toString().padLeft(2, '0')}',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.black),
                  ).animate().shimmer(duration: 2.seconds),
                  Text(
                    'Exercise ${widget.currentIndex} of ${widget.totalExercises}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 7),

                  // Progress Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(widget.totalExercises, (index) {
                      Color color = index == widget.currentIndex - 1 ? Colors.orangeAccent : Colors.grey.withAlpha(_alphaFromOpacity(0.2));
                      double width = index == widget.currentIndex - 1 ? 24 : 8;
                      return AnimatedContainer(
                        duration: 300.ms,
                        height: 8,
                        width: width,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
                      );
                    }),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            const SizedBox(height: 4),

            // Video/Image Card
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => VideoPlayerScreen(videoUrl: widget.exercise.imageUrl)),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: DecorationImage(
                    image: NetworkImage(widget.exercise.imageUrl),
                    fit: BoxFit.cover,
                  ),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withAlpha(_alphaFromOpacity(0.05)), blurRadius: 10)
                  ],
                ),
                child: Center(
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
                    radius: 30,
                    child: const Icon(FontAwesomeIcons.play, color: Colors.orangeAccent, size: 20),
                  ).animate().scale(delay: 500.ms, duration: 600.ms, curve: Curves.elasticOut),
                ),
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 5),

            // Sets Info
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(FontAwesomeIcons.dumbbell, color: Colors.orangeAccent, size: 18),
                  const SizedBox(width: 10),
                  Text(
                    '${widget.exercise.sets} x ${widget.exercise.reps} reps',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    height: 20,
                    width: 1,
                    color: Colors.grey.withAlpha(_alphaFromOpacity(0.3)),
                  ),
                  Text(widget.exercise.muscles.split(',')[0], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ).animate().slideY(begin: 0.2),

            const SizedBox(height: 5),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Instructions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    widget.exercise.description,
                    style: const TextStyle(color: Colors.black87, height: 1.6, fontSize: 13),
                  ),
                  const SizedBox(height: 10),
                  const Text("Tips", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    '• Keep your core engaged throughout\n• Control the movement, don\'t rush\n• Breathe steadily\n• Maintain proper form',
                    style: TextStyle(color: Colors.grey[700], height: 1.5, fontSize: 12),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 55),
                  side: const BorderSide(color: Colors.black),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  if (widget.currentIndex < widget.totalExercises) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExerciseDetailScreen(
                          exercise: Exercise(
                            name: 'Next Exercise',
                            sets: '3',
                            reps: '45',
                            muscles: 'Various',
                            imageUrl: widget.exercise.imageUrl,
                          ),
                          currentIndex: widget.currentIndex + 1,
                          totalExercises: widget.totalExercises,
                        ),
                      ),
                    );
                  }
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(FontAwesomeIcons.forward, size: 14, color: Colors.black),
                    SizedBox(width: 8),
                    Text('Skip', style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow[700],
                  minimumSize: const Size(0, 55),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExerciseCompleteScreen(
                        exercise: widget.exercise,
                        nextExerciseIndex: widget.currentIndex + 1,
                        totalExercises: widget.totalExercises,
                      ),
                    ),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(FontAwesomeIcons.check, size: 14, color: Colors.black),
                    SizedBox(width: 8),
                    Text('Complete', style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ).animate().slideY(begin: 1),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: EXERCISE COMPLETE SCREEN
// ---------------------------------------------------------------------------

class ExerciseCompleteScreen extends StatelessWidget {
  final Exercise exercise;
  final int nextExerciseIndex;
  final int totalExercises;

  const ExerciseCompleteScreen({
    super.key,
    required this.exercise,
    required this.nextExerciseIndex,
    required this.totalExercises,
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
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.yellow[700]!.withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                FontAwesomeIcons.check,
                size: 60,
                color: Colors.yellow,
              ),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            Text(
              'Exercise Complete!',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            Text(
              exercise.name,
              style: GoogleFonts.poppins(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ).animate().fadeIn(delay: 300.ms),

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
                      Text('Sets', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text(exercise.sets, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Reps', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text(exercise.reps, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Calories', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text('45 kcal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),

            const SizedBox(height: 40),

            if (nextExerciseIndex <= totalExercises)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExerciseDetailScreen(
                          exercise: Exercise(
                            name: 'Next Exercise',
                            sets: '3',
                            reps: '45',
                            muscles: 'Various',
                            imageUrl: exercise.imageUrl,
                          ),
                          currentIndex: nextExerciseIndex,
                          totalExercises: totalExercises,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[700],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Next Exercise',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

            const SizedBox(height: 12),

            if (nextExerciseIndex > totalExercises)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const WorkoutCompleteScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow[700],
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Finish Workout',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

            TextButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text(
                'Back to Workouts',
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
// SCREEN 4: WORKOUT COMPLETE SCREEN
// ---------------------------------------------------------------------------

class WorkoutCompleteScreen extends StatelessWidget {
  const WorkoutCompleteScreen({super.key});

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
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.yellow[700]!.withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                FontAwesomeIcons.trophy,
                size: 60,
                color: Colors.yellow,
              ),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            Text(
              'Workout Complete!',
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            Text(
              'Great job! You\'ve finished your workout',
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 32),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Duration', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text('32:45', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Calories', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text('285 kcal', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Exercises', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text('6/6', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Sets', style: GoogleFonts.poppins(color: Colors.grey)),
                      Text('19', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),

            const SizedBox(height: 40),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const WorkoutHistoryScreen()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.yellow),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      'History',
                      style: GoogleFonts.poppins(
                        color: Colors.yellow[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) =>  LowerBodyPower()),
                            (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow[700],
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      'Done',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: VIDEO PLAYER SCREEN
// ---------------------------------------------------------------------------

class VideoPlayerScreen extends StatelessWidget {
  final String videoUrl;

  const VideoPlayerScreen({super.key, required this.videoUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Exercise Tutorial',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 300,
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage(videoUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white.withAlpha(_alphaFromOpacity(0.8)),
                  child: const Icon(
                    FontAwesomeIcons.play,
                    size: 30,
                    color: Colors.orangeAccent,
                  ),
                ),
              ),
            ).animate().scale(),
            const SizedBox(height: 20),
            const Text(
              'Video playback would start here',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: WORKOUT STATS SCREEN
// ---------------------------------------------------------------------------

class WorkoutStatsScreen extends StatelessWidget {
  const WorkoutStatsScreen({super.key});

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
          'Workout Statistics',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStatCard('Total Workouts', '24', 'This month'),
            _buildStatCard('Total Time', '12.5h', 'This week'),
            _buildStatCard('Calories Burned', '3,450', 'Total'),
            _buildStatCard('Average Duration', '32 min', 'Per workout'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String period) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
              Text(
                value,
                style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Text(
            period,
            style: GoogleFonts.poppins(color: Colors.orangeAccent, fontSize: 12),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: WORKOUT HISTORY SCREEN
// ---------------------------------------------------------------------------

class WorkoutHistoryScreen extends StatelessWidget {
  const WorkoutHistoryScreen({super.key});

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
          'Workout History',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHistoryItem('Today', 'Lower Body Power', '32 min', '285 kcal', true),
          _buildHistoryItem('Yesterday', 'Upper Body Strength', '45 min', '380 kcal', true),
          _buildHistoryItem('Mar 15', 'Full Body HIIT', '25 min', '320 kcal', true),
          _buildHistoryItem('Mar 14', 'Core Workout', '20 min', '180 kcal', true),
          _buildHistoryItem('Mar 12', 'Cardio Session', '30 min', '290 kcal', false),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(String date, String title, String duration, String calories, bool completed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: completed ? Colors.yellow[700]!.withAlpha(_alphaFromOpacity(0.2)) : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              completed ? Icons.check_circle : Icons.history,
              color: completed ? Colors.yellow[700] : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  title,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Icon(Icons.timer, size: 12, color: Colors.grey[600]),
                    const SizedBox(width: 2),
                    Text(
                      duration,
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 8),
                    Icon(FontAwesomeIcons.fire, size: 12, color: Colors.orange),
                    const SizedBox(width: 2),
                    Text(
                      calories,
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: WORKOUT CALENDAR SCREEN
// ---------------------------------------------------------------------------

class WorkoutCalendarScreen extends StatelessWidget {
  const WorkoutCalendarScreen({super.key});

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
          'Workout Calendar',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    'August 2026',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      childAspectRatio: 1,
                    ),
                    itemCount: 31,
                    itemBuilder: (context, index) {
                      int day = index + 1;
                      bool hasWorkout = day == 12 || day == 14 || day == 15 || day == 18 || day == 20;
                      return Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: hasWorkout ? Colors.yellow[700]!.withAlpha(_alphaFromOpacity(0.1)) : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '$day',
                            style: GoogleFonts.poppins(
                              fontWeight: hasWorkout ? FontWeight.bold : FontWeight.normal,
                              color: hasWorkout ? Colors.yellow[700] : Colors.black,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildLegend('Workout Day', Colors.yellow[700]!),
            _buildLegend('Rest Day', Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color.withAlpha(_alphaFromOpacity(0.2)),
              shape: BoxShape.circle,
              border: Border.all(color: color),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.poppins(),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 9: WORKOUT CHAT SCREEN
// ---------------------------------------------------------------------------

class WorkoutChatScreen extends StatefulWidget {
  const WorkoutChatScreen({super.key});

  @override
  State<WorkoutChatScreen> createState() => _WorkoutChatScreenState();
}

class _WorkoutChatScreenState extends State<WorkoutChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages = [
    {'sender': 'trainer', 'message': 'Great job on your workout today!', 'time': '10:30 AM'},
    {'sender': 'user', 'message': 'Thanks! It was tough but I pushed through.', 'time': '10:32 AM'},
    {'sender': 'trainer', 'message': 'Remember to stretch properly and hydrate well.', 'time': '10:33 AM'},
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
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Coach Mike',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  'Online',
                  style: GoogleFonts.poppins(fontSize: 10, color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isTrainer = msg['sender'] == 'trainer';
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    mainAxisAlignment: isTrainer ? MainAxisAlignment.start : MainAxisAlignment.end,
                    children: [
                      if (isTrainer) ...[
                        CircleAvatar(
                          radius: 12,
                          backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/men/32.jpg'),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isTrainer ? Colors.grey[100] : Colors.yellow[700],
                            borderRadius: BorderRadius.circular(20).copyWith(
                              bottomLeft: isTrainer ? const Radius.circular(4) : const Radius.circular(20),
                              bottomRight: isTrainer ? const Radius.circular(20) : const Radius.circular(4),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                msg['message']!,
                                style: GoogleFonts.poppins(
                                  color: isTrainer ? Colors.black : Colors.black,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                msg['time']!,
                                style: GoogleFonts.poppins(
                                  fontSize: 8,
                                  color: isTrainer ? Colors.grey : Colors.black54,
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
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.yellow[700],
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.black),
                    onPressed: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          _messages.add({
                            'sender': 'user',
                            'message': _messageController.text,
                            'time': 'Just now',
                          });
                          _messageController.clear();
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