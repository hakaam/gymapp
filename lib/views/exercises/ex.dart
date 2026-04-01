import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for opacity as requested
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enum with requested naming convention
enum ExerciseDifficulty { easy, medium, hard }

// Exercise model
class Exercise {
  final String title;
  final String time;
  final String reps;
  final ExerciseDifficulty difficulty;
  final String imageUrl;
  final String description;
  final String instructions;
  final List<String> muscleGroups;

  Exercise({
    required this.title,
    required this.time,
    required this.reps,
    required this.difficulty,
    required this.imageUrl,
    this.description =
        "This exercise targets multiple muscle groups and helps improve strength and endurance.",
    this.instructions =
        "1. Start in proper position\n2. Maintain form throughout\n3. Control the movement\n4. Breathe steadily",
    this.muscleGroups = const ["Chest", "Shoulders", "Triceps"],
  });
}

// Workout plan model
class WorkoutPlan {
  final String name;
  final String duration;
  final String exercises;
  final String intensity;
  final Color color;

  WorkoutPlan({
    required this.name,
    required this.duration,
    required this.exercises,
    required this.intensity,
    required this.color,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: EXERCISES SCREEN (MAIN)
// ---------------------------------------------------------------------------

class ExercisesScreen extends StatefulWidget {
  const ExercisesScreen({super.key});

  @override
  State<ExercisesScreen> createState() => ExercisesScreenState();
}

class ExercisesScreenState extends State<ExercisesScreen> {
  String selectedCategory = "Strength";
  final List<String> categories = [
    "Cardio",
    "Strength",
    "Stretching",
    "Full Body",
  ];

  final List<Exercise> cardioExercises = [
    Exercise(
      title: "Jumping Jacks",
      time: "45 sec",
      reps: "3 reps",
      difficulty: ExerciseDifficulty.easy,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Full Body", "Cardio"],
    ),
    Exercise(
      title: "High Knees",
      time: "30 sec",
      reps: "4 reps",
      difficulty: ExerciseDifficulty.medium,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Legs", "Core"],
    ),
  ];

  final List<Exercise> strengthExercises = [
    Exercise(
      title: "Dumbbell Shoulder Press",
      time: "30 sec",
      reps: "3 reps",
      difficulty: ExerciseDifficulty.easy,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663127710106-786eb7c45433?q=80&w=1427&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Shoulders", "Triceps"],
    ),
    Exercise(
      title: "Bench Press",
      time: "30 sec",
      reps: "4 reps",
      difficulty: ExerciseDifficulty.medium,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133555791-095209f6e63b?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Chest", "Triceps", "Shoulders"],
    ),
    Exercise(
      title: "Battle Ropes",
      time: "30 sec",
      reps: "4 reps",
      difficulty: ExerciseDifficulty.hard,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133414797-bf81461b5daa?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Shoulders", "Arms", "Core"],
    ),
    Exercise(
      title: "Seated Dumbbell Shoulder Press",
      time: "30 sec",
      reps: "4 reps",
      difficulty: ExerciseDifficulty.hard,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Shoulders", "Triceps"],
    ),
    Exercise(
      title: "Hamstring Stretch",
      time: "45 sec",
      reps: "2 reps",
      difficulty: ExerciseDifficulty.easy,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133414797-bf81461b5daa?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Hamstrings", "Lower Back"],
    ),
    Exercise(
      title: "Quad Stretch",
      time: "30 sec",
      reps: "2 reps",
      difficulty: ExerciseDifficulty.easy,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Quadriceps"],
    ),
  ];

  final List<Exercise> stretchingExercises = [
    Exercise(
      title: "Hamstring Stretch",
      time: "45 sec",
      reps: "2 reps",
      difficulty: ExerciseDifficulty.easy,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133414797-bf81461b5daa?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Hamstrings", "Lower Back"],
    ),
    Exercise(
      title: "Quad Stretch",
      time: "30 sec",
      reps: "2 reps",
      difficulty: ExerciseDifficulty.easy,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Quadriceps"],
    ),
  ];

  final List<Exercise> fullBodyExercises = [
    Exercise(
      title: "Burpees",
      time: "45 sec",
      reps: "3 reps",
      difficulty: ExerciseDifficulty.hard,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133857103-4bbc6d26c090?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Full Body", "Cardio"],
    ),
    Exercise(
      title: "Mountain Climbers",
      time: "30 sec",
      reps: "4 reps",
      difficulty: ExerciseDifficulty.medium,
      imageUrl:
          "https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      muscleGroups: ["Core", "Shoulders", "Legs"],
    ),
  ];

  List<Exercise> get filteredExercises {
    switch (selectedCategory) {
      case "Cardio":
        return cardioExercises;
      case "Strength":
        return strengthExercises;
      case "Stretching":
        return stretchingExercises;
      case "Full Body":
        return fullBodyExercises;
      default:
        return strengthExercises;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Exercises",
          style: GoogleFonts.poppins(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.clock, color: Colors.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const WorkoutHistoryScreen(),
                ),
              );
            },
          ).animate().scale(delay: 100.ms),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              child: CircleAvatar(
                backgroundColor: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                child: const Icon(
                  FontAwesomeIcons.magnifyingGlass,
                  size: 16,
                  color: Colors.black,
                ),
              ),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: Column(
        children: [
          // Category Tabs
          _buildCategoryList().animate().fadeIn(delay: 300.ms),

          // Exercise Cards
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
              itemCount: filteredExercises.length,
              itemBuilder: (context, index) {
                final exercise = filteredExercises[index];
                return ExerciseCard(exercise: exercise, index: index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = selectedCategory == categories[index];
          return GestureDetector(
            onTap: () => setState(() => selectedCategory = categories[index]),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF57FF82)
                    : Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                categories[index],
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.black : Colors.grey[700],
                ),
              ),
            ),
          ).animate().scale(delay: (index * 50).ms);
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// EXERCISE CARD WIDGET
// ---------------------------------------------------------------------------

class ExerciseCard extends StatelessWidget {
  final Exercise exercise;
  final int index;

  const ExerciseCard({super.key, required this.exercise, required this.index});

  @override
  Widget build(BuildContext context) {
    Color diffColor;
    String diffLabel;

    switch (exercise.difficulty) {
      case ExerciseDifficulty.easy:
        diffColor = const Color(0xFF57FF82);
        diffLabel = "Easy";
        break;
      case ExerciseDifficulty.medium:
        diffColor = const Color(0xFFFFEB3B);
        diffLabel = "Medium";
        break;
      case ExerciseDifficulty.hard:
        diffColor = const Color(0xFFFF5722);
        diffLabel = "Hard";
        break;
    }

    return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ExerciseDetailScreen(exercise: exercise),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Exercise Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    exercise.imageUrl,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (c, o, s) => Container(
                      color: Colors.grey[300],
                      width: 100,
                      height: 100,
                      child: const Icon(Icons.fitness_center),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Exercise Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              exercise.title,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: diffColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              diffLabel,
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Muscle Groups
                      Row(
                        children: [
                          Wrap(
                            spacing: 4,
                            children: exercise.muscleGroups
                                .take(2)
                                .map(
                                  (group) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: diffColor.withAlpha(
                                        _alphaFromOpacity(0.1),
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      group,
                                      style: GoogleFonts.poppins(
                                        fontSize: 8,
                                        color: diffColor,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.withAlpha(
                                _alphaFromOpacity(0.05),
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Start",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Icon(
                                  FontAwesomeIcons.chevronRight,
                                  size: 10,
                                  color: diffColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(
                            FontAwesomeIcons.stopwatch,
                            size: 14,
                            color: diffColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            exercise.time,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Icon(
                            FontAwesomeIcons.rotateRight,
                            size: 14,
                            color: diffColor,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            exercise.reps,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),

                      // Start Button
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
        .animate()
        .fadeIn(delay: (index * 100).ms, duration: 500.ms)
        .slideY(begin: 0.1, end: 0);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: EXERCISE DETAIL SCREEN
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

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
                  ),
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
                  Image.network(exercise.imageUrl, fit: BoxFit.cover),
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
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 20),
                // Title and Difficulty
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        exercise.title,
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: exercise.difficulty == ExerciseDifficulty.easy
                            ? const Color(0xFF57FF82)
                            : exercise.difficulty == ExerciseDifficulty.medium
                            ? const Color(0xFFFFEB3B)
                            : const Color(0xFFFF5722),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        exercise.difficulty.toString().split('.').last,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 200.ms),

                const SizedBox(height: 16),

                // Stats Row
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(
                        FontAwesomeIcons.stopwatch,
                        exercise.time,
                        "Duration",
                      ),
                      _buildStatItem(
                        FontAwesomeIcons.rotateRight,
                        exercise.reps,
                        "Sets/Reps",
                      ),
                      _buildStatItem(
                        Icons.fitness_center,
                        "${exercise.muscleGroups.length}",
                        "Muscles",
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 300.ms),

                const SizedBox(height: 24),

                // Description
                _buildSection(
                  "Description",
                  exercise.description,
                ).animate().fadeIn(delay: 400.ms),

                const SizedBox(height: 24),

                // Instructions
                _buildSection(
                  "Instructions",
                  exercise.instructions,
                ).animate().fadeIn(delay: 500.ms),

                const SizedBox(height: 24),

                // Muscle Groups
                Text(
                  "Target Muscles",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 12),

                Wrap(
                  spacing: 8,
                  children: exercise.muscleGroups
                      .map(
                        (muscle) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            muscle,
                            style: GoogleFonts.poppins(fontSize: 14),
                          ),
                        ),
                      )
                      .toList(),
                ).animate().fadeIn(delay: 700.ms),

                const SizedBox(height: 30),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => WorkoutPlansScreen(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                            color:
                                exercise.difficulty == ExerciseDifficulty.easy
                                ? const Color(0xFF57FF82)
                                : exercise.difficulty ==
                                      ExerciseDifficulty.medium
                                ? const Color(0xFFFFEB3B)
                                : const Color(0xFFFF5722),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          "Add to Plan",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WorkoutTimerScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              exercise.difficulty == ExerciseDifficulty.easy
                              ? const Color(0xFF57FF82)
                              : exercise.difficulty == ExerciseDifficulty.medium
                              ? const Color(0xFFFFEB3B)
                              : const Color(0xFFFF5722),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: Text(
                          "Start",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.2),

                const SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.grey[700]),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.grey[700],
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT PLANS SCREEN
// ---------------------------------------------------------------------------

class WorkoutPlansScreen extends StatelessWidget {
  WorkoutPlansScreen({super.key});

  final List<WorkoutPlan> plans = [
    WorkoutPlan(
      name: "Beginner Strength",
      duration: "30 min",
      exercises: "8 exercises",
      intensity: "Beginner",
      color: const Color(0xFF57FF82),
    ),
    WorkoutPlan(
      name: "HIIT Cardio",
      duration: "20 min",
      exercises: "12 exercises",
      intensity: "Intermediate",
      color: const Color(0xFFFFEB3B),
    ),
    WorkoutPlan(
      name: "Advanced Full Body",
      duration: "45 min",
      exercises: "15 exercises",
      intensity: "Advanced",
      color: const Color(0xFFFF5722),
    ),
    WorkoutPlan(
      name: "Core Crusher",
      duration: "25 min",
      exercises: "10 exercises",
      intensity: "Intermediate",
      color: const Color(0xFF8B42FF),
    ),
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
          "Workout Plans",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: plans.length,
        itemBuilder: (context, index) {
          final plan = plans[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PlanDetailScreen(plan: plan),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: plan.color.withAlpha(_alphaFromOpacity(0.2)),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      index == 0
                          ? Icons.fitness_center
                          : index == 1
                          ? Icons.directions_run
                          : index == 2
                          ? Icons.accessibility_new
                          : Icons.fitness_center,
                      color: plan.color,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plan.name,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.timer,
                              size: 12,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              plan.duration,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Icon(
                              FontAwesomeIcons.dumbbell,
                              size: 12,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              plan.exercises,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: plan.color,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      plan.intensity,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: (index * 100).ms).slideX(),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: PLAN DETAIL SCREEN
// ---------------------------------------------------------------------------

class PlanDetailScreen extends StatelessWidget {
  final WorkoutPlan plan;

  const PlanDetailScreen({super.key, required this.plan});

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
          plan.name,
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
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: plan.color.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildPlanStat("Duration", plan.duration),
                    _buildPlanStat("Exercises", plan.exercises),
                    _buildPlanStat("Intensity", plan.intensity),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              Text(
                "Exercises",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              ...List.generate(
                8,
                (index) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: plan.color.withAlpha(_alphaFromOpacity(0.2)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "${index + 1}",
                            style: TextStyle(
                              color: plan.color,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Exercise ${index + 1}",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "3 sets • 12 reps",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.play_circle_outline, color: Colors.grey),
                    ],
                  ),
                ),
              ).map((widget) => widget.animate().fadeIn().slideX()),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WorkoutTimerScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: plan.color,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    "Start Workout",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: WORKOUT TIMER SCREEN
// ---------------------------------------------------------------------------

class WorkoutTimerScreen extends StatefulWidget {
  const WorkoutTimerScreen({super.key});

  @override
  State<WorkoutTimerScreen> createState() => _WorkoutTimerScreenState();
}

class _WorkoutTimerScreenState extends State<WorkoutTimerScreen> {
  final int _seconds = 0;
  bool _isRunning = false;
  late final int _currentExercise = 1;
  final int _totalExercises = 8;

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
        title: Text(
          "Workout Timer",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF57FF82), Color(0xFFFFEB3B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Text(
                    "Exercise $_currentExercise/$_totalExercises",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.skip_previous,
                          color: Colors.white,
                          size: 32,
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(width: 20),
                      Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            _isRunning ? Icons.pause : Icons.play_arrow,
                            size: 32,
                          ),
                          onPressed: () {
                            setState(() {
                              _isRunning = !_isRunning;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(
                          Icons.skip_next,
                          color: Colors.white,
                          size: 32,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().scale(),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Next Exercise",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Exercise ${_currentExercise + 1}/$_totalExercises",
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF57FF82,
                          ).withAlpha(_alphaFromOpacity(0.2)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.fitness_center,
                          color: Color(0xFF57FF82),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Jumping Jacks",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "30 seconds",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WorkoutCompleteScreen(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF57FF82)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Skip Rest",
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().fadeIn(delay: 300.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: WORKOUT COMPLETE SCREEN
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
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Color(0xFF57FF82),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, size: 60, color: Colors.black),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            Text(
              "Workout Complete!",
              style: GoogleFonts.poppins(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            Text(
              "Great job! You've completed your workout",
              style: GoogleFonts.poppins(color: Colors.grey),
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
                      Text(
                        "Duration",
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                      Text(
                        "30:45",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Calories",
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                      Text(
                        "285 kcal",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Exercises",
                        style: GoogleFonts.poppins(color: Colors.grey),
                      ),
                      Text(
                        "8/8",
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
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
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const ExercisesScreen(),
                    ),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF57FF82),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Done",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WorkoutHistoryScreen(),
                  ),
                );
              },
              child: Text(
                "View Summary",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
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
          "Workout History",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHistoryCard(
            "Today",
            "30 min workout",
            "285 kcal",
            "8 exercises",
            true,
          ),
          _buildHistoryCard(
            "Yesterday",
            "45 min full body",
            "420 kcal",
            "12 exercises",
            true,
          ),
          _buildHistoryCard(
            "Mar 15",
            "20 min HIIT",
            "240 kcal",
            "6 exercises",
            true,
          ),
          _buildHistoryCard(
            "Mar 14",
            "Strength training",
            "380 kcal",
            "10 exercises",
            true,
          ),
          _buildHistoryCard(
            "Mar 12",
            "Core workout",
            "210 kcal",
            "8 exercises",
            true,
          ),
          _buildHistoryCard(
            "Mar 10",
            "Cardio session",
            "320 kcal",
            "15 exercises",
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(
    String date,
    String title,
    String calories,
    String exercises,
    bool completed,
  ) {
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
              color: completed
                  ? const Color(0xFF57FF82).withAlpha(_alphaFromOpacity(0.2))
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              completed ? Icons.check_circle : Icons.history,
              color: completed ? const Color(0xFF57FF82) : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    Icon(
                      Icons.local_fire_department,
                      size: 12,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      calories,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.fitness_center,
                      size: 12,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 2),
                    Text(
                      exercises,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey[400]),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: SEARCH SCREEN
// ---------------------------------------------------------------------------

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> popularSearches = [
    "Bench Press",
    "Squats",
    "Push-ups",
    "Deadlifts",
    "Pull-ups",
    "Lunges",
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
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(30),
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search exercises...",
                  border: InputBorder.none,
                  icon: const Icon(
                    FontAwesomeIcons.magnifyingGlass,
                    size: 16,
                    color: Colors.grey,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear, size: 16),
                    onPressed: () {
                      _searchController.clear();
                    },
                  ),
                ),
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 24),

            if (_searchController.text.isEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular Searches",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                children: popularSearches
                    .map(
                      (term) => GestureDetector(
                        onTap: () {
                          setState(() {
                            _searchController.text = term;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(term),
                        ),
                      ),
                    )
                    .toList(),
              ).animate().fadeIn(delay: 300.ms),
            ],

            if (_searchController.text.isNotEmpty) ...[
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: [
                    _buildSearchResult("Bench Press", "Chest • 3x12"),
                    _buildSearchResult(
                      "Incline Bench Press",
                      "Upper Chest • 4x10",
                    ),
                    _buildSearchResult("Dumbbell Bench Press", "Chest • 3x12"),
                    _buildSearchResult(
                      "Close-Grip Bench Press",
                      "Triceps • 3x15",
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResult(String title, String subtitle) {
    return GestureDetector(
      onTap: () {
        // Navigate to exercise detail
        Navigator.pop(context);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(
                  0xFF57FF82,
                ).withAlpha(_alphaFromOpacity(0.2)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.fitness_center,
                color: Color(0xFF57FF82),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn().slideX();
  }
}
