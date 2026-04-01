import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

/// Helper to handle requested opacity logic
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Models
class Program {
  final String title;
  final String description;
  final String duration;
  final String frequency;
  final String level;
  final String equipment;
  final double progress;
  final String imageUrl;
  final Color color;
  final List<WorkoutDay> workouts;

  Program({
    required this.title,
    required this.description,
    required this.duration,
    required this.frequency,
    required this.level,
    required this.equipment,
    required this.progress,
    required this.imageUrl,
    required this.color,
    required this.workouts,
  });
}

class WorkoutDay {
  final String day;
  final String title;
  final String duration;
  final int exercises;
  final bool isCompleted;

  WorkoutDay({
    required this.day,
    required this.title,
    required this.duration,
    required this.exercises,
    this.isCompleted = false,
  });
}

class Exercise {
  final String name;
  final String sets;
  final String reps;
  final String rest;
  final String imageUrl;
  final bool isCompleted;

  Exercise({
    required this.name,
    required this.sets,
    required this.reps,
    required this.rest,
    required this.imageUrl,
    this.isCompleted = false,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: PROGRAMS SCREEN (MAIN)
// ---------------------------------------------------------------------------

class ProgramsScreen extends StatefulWidget {
  const ProgramsScreen({super.key});

  @override
  State<ProgramsScreen> createState() => ProgramsScreenState();
}

class ProgramsScreenState extends State<ProgramsScreen> {
  int selectedCategoryIndex = 0;
  final List<String> categories = ["All Program", "Intermediate", "Advanced"];

  // Brand Colors
   Color orangeAccent = Color(0xFFF09E47);
   Color softBg = Color(0xFFFFF7F0);

  late final List<Program> programs = [
    Program(
      title: "30-Day Full Body Challenge",
      description: "Build strength, burn fat, and improve endurance",
      duration: "30 Days",
      frequency: "5 days/week",
      level: "Intermediate",
      equipment: "Minimal",
      progress: 0.0,
      imageUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      color: orangeAccent,
      workouts: List.generate(30, (index) => WorkoutDay(
        day: "Day ${index + 1}",
        title: index % 2 == 0 ? "Full Body Workout" : "Cardio & Core",
        duration: "${45 + (index % 15)} min",
        exercises: 8 + (index % 4),
        isCompleted: index < 0,
      )),
    ),
    Program(
      title: "Muscle Builder",
      description: "Build lean muscle mass with progressive overload",
      duration: "14 Days",
      frequency: "4 days/week",
      level: "Intermediate",
      equipment: "Gym",
      progress: 0.45,
      imageUrl: "https://plus.unsplash.com/premium_photo-1753211478057-13792c81570f?q=80&w=1434&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      color: const Color(0xFF4CAF50),
      workouts: List.generate(14, (index) => WorkoutDay(
        day: "Day ${index + 1}",
        title: index % 3 == 0 ? "Chest & Triceps" :
        index % 3 == 1 ? "Back & Biceps" : "Legs & Shoulders",
        duration: "60 min",
        exercises: 10,
        isCompleted: index < 6,
      )),
    ),
    Program(
      title: "Fat Burn Boost",
      description: "High-intensity workouts for maximum fat loss",
      duration: "8 Weeks",
      frequency: "6 days/week",
      level: "Advanced",
      equipment: "Minimal",
      progress: 0.20,
      imageUrl: "https://plus.unsplash.com/premium_photo-1661513653813-a30f15959c4f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      color: const Color(0xFFF44336),
      workouts: List.generate(56, (index) => WorkoutDay(
        day: "Week ${(index ~/ 7) + 1} - Day ${(index % 7) + 1}",
        title: "HIIT & Cardio",
        duration: "45 min",
        exercises: 12,
        isCompleted: index < 11,
      )),
    ),
  ];

  List<Program> get filteredPrograms {
    if (selectedCategoryIndex == 0) return programs;
    if (selectedCategoryIndex == 1) {
      return programs.where((p) => p.level == "Intermediate").toList();
    }
    return programs.where((p) => p.level == "Advanced").toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
            icon: const Icon(Icons.chevron_left, color: Colors.black),
            onPressed: () => Navigator.maybePop(context),
          ).animate().fadeIn(duration: 400.ms).scale(delay: 100.ms),
        ),
        title: Text(
          "Programs",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2, end: 0),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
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
                icon: const Icon(Icons.settings_outlined, color: Colors.black),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                },
              ),
            ).animate().fadeIn(duration: 400.ms).scale(delay: 200.ms),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 1. SEARCH BAR
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SearchScreen()),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
                          blurRadius: 20,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 8),
                        const FaIcon(FontAwesomeIcons.wandMagicSparkles, size: 18, color: Colors.grey),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Asked anything about your programs",
                            style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                            color: Color(0xFF191A1A),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.mic_none, color: Colors.white, size: 20),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

                const SizedBox(height: 6),

                // 2. CHOOSE A PLAN HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Choose a plan",
                      style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                    ).animate().fadeIn(delay: 400.ms),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AllProgramsScreen()),
                        );
                      },
                      child: Text(
                        "View All",
                        style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ).animate().fadeIn(delay: 400.ms),
                  ],
                ),

                const SizedBox(height: 5),

                // 3. HORIZONTAL CATEGORIES
                SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedCategoryIndex == index;
                      return GestureDetector(
                        onTap: () => setState(() => selectedCategoryIndex = index),
                        child: Container(
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          decoration: BoxDecoration(
                            color: isSelected ? orangeAccent : Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            border: Border.all(
                              color: isSelected ? Colors.transparent : Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            categories[index],
                            style: GoogleFonts.poppins(
                              color: isSelected ? Colors.white : Colors.black87,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ).animate().scale(delay: (index * 100).ms),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 8),

                // 4. MAIN FEATURE CARD
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProgramDetailScreen(program: programs[0]),
                      ),
                    );
                  },
                  child: Container(
                    height: 190,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      image: const DecorationImage(
                        image: NetworkImage("https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withAlpha(_alphaFromOpacity(0.8)),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          right: 20,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.north_east, color: Colors.white, size: 20),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                programs[0].title,
                                style: GoogleFonts.poppins(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                programs[0].description,
                                style: GoogleFonts.poppins(color: Colors.white70, fontSize: 11),
                              ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  _buildIconInfo(Icons.calendar_month, programs[0].duration),
                                  _buildIconInfo(Icons.repeat, programs[0].frequency),
                                  _buildIconInfo(Icons.signal_cellular_alt, programs[0].level),
                                  _buildIconInfo(Icons.fitness_center, programs[0].equipment),
                                ],
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ProgramDetailScreen(program: programs[0]),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: orangeAccent,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                  elevation: 0,
                                ),
                                child: const Text("Start Program", style: TextStyle(fontWeight: FontWeight.bold)),
                              ).animate().shimmer(delay: 2.seconds, duration: 1.seconds),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: 500.ms).slideX(begin: 0.1),

                const SizedBox(height: 7),

                // 5. PROGRAM LIST HEADER
                Text(
                  "Program List",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 2),

                // 6. PROGRAM LIST ITEMS
                ...filteredPrograms.skip(1).map((program) => ProgramItemTile(
                  program: program,
                  delay: 700 + filteredPrograms.indexOf(program) * 100,
                )),

                const SizedBox(height: 100),
              ],
            ),
          ),

          // 7. FLOATING ACTION BUTTON
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CreateProgramScreen()),
                  );
                },
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: orangeAccent,
                    shape: BoxShape.circle,
                    boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 15, offset: Offset(0, 5))],
                  ),
                  child: const Icon(Icons.add, color: Colors.black, size: 36),
                ),
              ).animate().scale(delay: 900.ms, curve: Curves.elasticOut),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconInfo(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 14),
          const SizedBox(width: 4),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 9)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PROGRAM ITEM TILE
// ---------------------------------------------------------------------------

class ProgramItemTile extends StatelessWidget {
  final Program program;
  final int delay;

  const ProgramItemTile({
    super.key,
    required this.program,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    const Color orangeAccent = Color(0xFFF09E47);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProgramDetailScreen(program: program),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.04)),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(program.title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.calendar_month, size: 14, color: Colors.grey),
                      const SizedBox(width: 6),
                      Text("${program.duration} • ${program.level}", style: const TextStyle(color: Colors.grey, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProgramDetailScreen(program: program),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: orangeAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: const Text("View all", style: TextStyle(fontSize: 12)),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        height: 40,
                        width: 40,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            PieChart(
                              PieChartData(
                                sectionsSpace: 0,
                                centerSpaceRadius: 14,
                                startDegreeOffset: 270,
                                sections: [
                                  PieChartSectionData(
                                    color: orangeAccent,
                                    value: program.progress * 100,
                                    radius: 4,
                                    showTitle: false,
                                  ),
                                  PieChartSectionData(
                                    color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
                                    value: (1 - program.progress) * 100,
                                    radius: 4,
                                    showTitle: false,
                                  ),
                                ],
                              ),
                            ),
                            Text("${(program.progress * 100).toInt()}%", style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  program.imageUrl,
                  height: 120,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ).animate().scale(delay: (delay + 100).ms, duration: 600.ms, curve: Curves.easeOutBack),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1, end: 0);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: PROGRAM DETAIL SCREEN
// ---------------------------------------------------------------------------

class ProgramDetailScreen extends StatelessWidget {
  final Program program;

  const ProgramDetailScreen({super.key, required this.program});

  @override
  Widget build(BuildContext context) {
    const Color orangeAccent = Color(0xFFF09E47);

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
                    program.imageUrl,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withAlpha(_alphaFromOpacity(0.8)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          program.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          program.description,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            _buildInfoChip(Icons.calendar_month, program.duration),
                            const SizedBox(width: 8),
                            _buildInfoChip(Icons.repeat, program.frequency),
                            const SizedBox(width: 8),
                            _buildInfoChip(Icons.signal_cellular_alt, program.level),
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

                // Overview Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard("Duration", program.duration),
                    _buildStatCard("Workouts", "${program.workouts.length}"),
                    _buildStatCard("Equipment", program.equipment),
                  ],
                ).animate().fadeIn(delay: 200.ms),

                const SizedBox(height: 10),

                // Progress Section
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
                          const Text("Overall Progress", style: TextStyle(fontWeight: FontWeight.bold)),
                          Text("${(program.progress * 100).toInt()}%", style: const TextStyle(color: orangeAccent, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: program.progress,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation(orangeAccent),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 300.ms),

                const SizedBox(height: 4),

                const Text(
                  "Workout Schedule",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ).animate().fadeIn(delay: 400.ms),

                const SizedBox(height: 7),

                // Workout Days List
                ...program.workouts.take(7).map((workout) => GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkoutDetailScreen(
                          workout: workout,
                          programTitle: program.title,
                        ),
                      ),
                    );
                  },
                  child: _buildWorkoutDay(workout),
                )),

                if (program.workouts.length > 7) ...[
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FullScheduleScreen(program: program),
                          ),
                        );
                      },
                      child: const Text("View Full Schedule"),
                    ),
                  ),
                ],

                const SizedBox(height: 30),

                // Start Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WorkoutDetailScreen(
                            workout: program.workouts.first,
                            programTitle: program.title,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: orangeAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Start Program",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),

                const SizedBox(height: 20),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(_alphaFromOpacity(0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 12),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }

  Widget _buildWorkoutDay(WorkoutDay workout) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: workout.isCompleted ? Colors.green.withAlpha(_alphaFromOpacity(0.05)) : Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: workout.isCompleted ? Colors.green : const Color(0xFFF09E47),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: workout.isCompleted
                  ? const Icon(Icons.check, color: Colors.white)
                  : Text(
                workout.day.split(' ').last,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(workout.day, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(workout.title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(workout.duration, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${workout.exercises} exercises', style: const TextStyle(color: Colors.grey, fontSize: 10)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: WORKOUT DETAIL SCREEN
// ---------------------------------------------------------------------------

class WorkoutDetailScreen extends StatelessWidget {
  final WorkoutDay workout;
  final String programTitle;

   WorkoutDetailScreen({
    super.key,
    required this.workout,
    required this.programTitle,
  });

  final List<Exercise> exercises =  [
    Exercise(
      name: "Push-ups",
      sets: "3",
      reps: "15",
      rest: "60s",
      imageUrl: "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=500",
    ),
    Exercise(
      name: "Pull-ups",
      sets: "3",
      reps: "10",
      rest: "60s",
      imageUrl: "https://plus.unsplash.com/premium_photo-1661513653813-a30f15959c4f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    Exercise(
      name: "Squats",
      sets: "4",
      reps: "20",
      rest: "45s",
      imageUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    Exercise(
      name: "Lunges",
      sets: "3",
      reps: "12",
      rest: "45s",
      imageUrl: "https://plus.unsplash.com/premium_photo-1753211478193-72f3564cfe46?q=80&w=1869&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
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
        title: Column(
          children: [
            Text(
              programTitle,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
            ),
            Text(
              workout.day,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.timer_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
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
                  gradient: LinearGradient(
                    colors: [const Color(0xFFF09E47), Colors.orange],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        workout.title,
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${workout.duration} • ${workout.exercises} exercises',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              const Text(
                "Exercises",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              ...exercises.map((exercise) => GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ExerciseDetailScreen(exercise: exercise),
                    ),
                  );
                },
                child: _buildExerciseItem(exercise),
              )),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const WorkoutTimerScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF09E47),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Start Workout",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExerciseItem(Exercise exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              exercise.imageUrl,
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
                Text(exercise.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('${exercise.sets} sets x ${exercise.reps} reps', style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Rest: ${exercise.rest}', style: const TextStyle(fontSize: 12)),
              const Icon(Icons.play_circle_outline, color: Color(0xFFF09E47)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: EXERCISE DETAIL SCREEN
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;

  const ExerciseDetailScreen({super.key, required this.exercise});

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
          exercise.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 250,
              width: double.infinity,
              child: Image.network(
                exercise.imageUrl,
                fit: BoxFit.cover,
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
                              exercise.name,
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF09E47).withAlpha(_alphaFromOpacity(0.1)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.fitness_center, size: 14, color: Color(0xFFF09E47)),
                            const SizedBox(width: 4),
                            Text(
                              '${exercise.sets}x${exercise.reps}',
                              style: const TextStyle(color: Color(0xFFF09E47), fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 16),

                  _buildInfoRow('Sets', exercise.sets),
                  _buildInfoRow('Reps', exercise.reps),
                  _buildInfoRow('Rest', exercise.rest),

                  const SizedBox(height: 24),

                  const Text(
                    'Instructions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 12),

                  const Text(
                    '1. Start in the proper position with good form.\n'
                        '2. Keep your core engaged throughout the movement.\n'
                        '3. Control the tempo, don\'t rush.\n'
                        '4. Breathe steadily - exhale on the effort.\n'
                        '5. Rest as prescribed between sets.',
                    style: TextStyle(height: 1.6, color: Colors.grey),
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 30),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFF09E47)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Save', style: TextStyle(color: Color(0xFFF09E47))),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF09E47),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: const Text('Start'),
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
        children: [
          Text('$label:', style: const TextStyle(color: Colors.grey)),
          const SizedBox(width: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: FULL SCHEDULE SCREEN
// ---------------------------------------------------------------------------

class FullScheduleScreen extends StatelessWidget {
  final Program program;

  const FullScheduleScreen({super.key, required this.program});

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
          program.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: program.workouts.length,
        itemBuilder: (context, index) {
          final workout = program.workouts[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: workout.isCompleted ? Colors.green.withAlpha(_alphaFromOpacity(0.05)) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: workout.isCompleted ? Colors.green : const Color(0xFFF09E47),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: workout.isCompleted
                        ? const Icon(Icons.check, color: Colors.white)
                        : Text(
                      '${index + 1}',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(workout.day, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text(workout.title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(workout.duration),
                    Text('${workout.exercises} exercises', style: const TextStyle(color: Colors.grey, fontSize: 10)),
                  ],
                ),
              ],
            ),
          ).animate().fadeIn(delay: (index * 50).ms).slideX();
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: ALL PROGRAMS SCREEN
// ---------------------------------------------------------------------------

class AllProgramsScreen extends StatelessWidget {
  const AllProgramsScreen({super.key});

  final List<Map<String, dynamic>> allPrograms = const [
    {
      'title': '30-Day Full Body Challenge',
      'duration': '30 Days',
      'level': 'Intermediate',
      'image': 'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=800',
      'rating': 4.8,
    },
    {
      'title': 'Muscle Builder',
      'duration': '14 Days',
      'level': 'Intermediate',
      'image': 'https://randomuser.me/api/portraits/men/32.jpg',
      'rating': 4.6,
    },
    {
      'title': 'Fat Burn Boost',
      'duration': '8 Weeks',
      'level': 'Advanced',
      'image': 'https://randomuser.me/api/portraits/women/44.jpg',
      'rating': 4.9,
    },
    {
      'title': 'Yoga for Beginners',
      'duration': '21 Days',
      'level': 'Beginner',
      'image': 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=800',
      'rating': 4.7,
    },
    {
      'title': 'HIIT Challenge',
      'duration': '4 Weeks',
      'level': 'Advanced',
      'image': 'https://images.unsplash.com/photo-1599058917765-a780eda07a3e?w=800',
      'rating': 4.5,
    },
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
        title: const Text(
          'All Programs',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: allPrograms.length,
        itemBuilder: (context, index) {
          final program = allPrograms[index];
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
                  child: Image.network(
                    program['image'],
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
                        program['title'],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          const SizedBox(width: 4),
                          Text('${program['rating']}', style: const TextStyle(fontSize: 12)),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF09E47).withAlpha(_alphaFromOpacity(0.1)),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              program['level'],
                              style: const TextStyle(fontSize: 10, color: Color(0xFFF09E47)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        program['duration'],
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ).animate().fadeIn(delay: (index * 50).ms).slideX();
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: WORKOUT TIMER SCREEN
// ---------------------------------------------------------------------------

class WorkoutTimerScreen extends StatefulWidget {
  const WorkoutTimerScreen({super.key});

  @override
  State<WorkoutTimerScreen> createState() => _WorkoutTimerScreenState();
}

class _WorkoutTimerScreenState extends State<WorkoutTimerScreen> {
  final int _seconds = 0;
  bool _isRunning = false;
  final int _currentExercise = 1;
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
        title: const Text(
          'Workout Timer',
          style: TextStyle(fontWeight: FontWeight.bold),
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
                  colors: [Color(0xFFF09E47), Colors.orange],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Text(
                    'Exercise $_currentExercise/$_totalExercises',
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}',
                    style: const TextStyle(color: Colors.white, fontSize: 64, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.skip_previous, color: Colors.white, size: 32),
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
                          icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow, size: 32),
                          onPressed: () {
                            setState(() {
                              _isRunning = !_isRunning;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.skip_next, color: Colors.white, size: 32),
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
                      const Text('Next Exercise', style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Exercise ${_currentExercise + 1}/$_totalExercises', style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF09E47).withAlpha(_alphaFromOpacity(0.2)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.fitness_center, color: Color(0xFFF09E47)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Push-ups', style: TextStyle(fontWeight: FontWeight.bold)),
                            const Text('3 sets • 15 reps', style: TextStyle(color: Colors.grey, fontSize: 12)),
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
                    MaterialPageRoute(builder: (context) => const WorkoutCompleteScreen()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFF09E47)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Skip Rest', style: TextStyle(color: Color(0xFFF09E47))),
              ),
            ).animate().fadeIn(delay: 300.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: WORKOUT COMPLETE SCREEN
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
                color: Color(0xFFF09E47),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 60,
                color: Colors.white,
              ),
            ).animate().scale(curve: Curves.elasticOut),

            const SizedBox(height: 24),

            const Text(
              'Workout Complete!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 8),

            const Text(
              'Great job! You\'ve completed your workout',
              style: TextStyle(color: Colors.grey),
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
                      const Text('Duration', style: TextStyle(color: Colors.grey)),
                      const Text('32:45', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Calories', style: TextStyle(color: Colors.grey)),
                      const Text('285 kcal', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Exercises', style: TextStyle(color: Colors.grey)),
                      const Text('8/8', style: TextStyle(fontWeight: FontWeight.bold)),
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
                    MaterialPageRoute(builder: (context) => const ProgramsScreen()),
                        (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF09E47),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Done', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProgressScreen()),
                );
              },
              child: const Text('View Progress', style: TextStyle(color: Color(0xFFF09E47))),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 9: PROGRESS SCREEN
// ---------------------------------------------------------------------------

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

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
          'My Progress',
          style: TextStyle(fontWeight: FontWeight.bold),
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
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: LineChart(
                  LineChartData(
                    gridData: FlGridData(show: true, drawVerticalLine: false),
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            const weeks = ['W1', 'W2', 'W3', 'W4'];
                            if (value.toInt() >= 0 && value.toInt() < weeks.length) {
                              return Text(weeks[value.toInt()]);
                            }
                            return const Text('');
                          },
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: true),
                      ),
                    ),
                    borderData: FlBorderData(show: true, border: Border.all(color: Colors.grey[300]!)),
                    lineBarsData: [
                      LineChartBarData(
                        spots: const [
                          FlSpot(0, 45),
                          FlSpot(1, 60),
                          FlSpot(2, 75),
                          FlSpot(3, 85),
                        ],
                        isCurved: true,
                        color: const Color(0xFFF09E47),
                        barWidth: 3,
                        dotData: FlDotData(show: true),
                        belowBarData: BarAreaData(
                          show: true,
                          color: const Color(0xFFF09E47).withAlpha(_alphaFromOpacity(0.1)),
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 24),

              _buildStatCard2('Total Workouts', '24', 'This month'),
              _buildStatCard2('Total Time', '12.5h', 'This month'),
              _buildStatCard2('Calories Burned', '3,450', 'Total'),
              _buildStatCard2('Current Streak', '5 days', 'Best: 12 days'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard2(String title, String value, String subtitle) {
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
              Text(title, style: const TextStyle(color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
          Text(subtitle, style: const TextStyle(color: Color(0xFFF09E47))),
        ],
      ),
    ).animate().fadeIn().slideX();
  }
}

// ---------------------------------------------------------------------------
// SCREEN 10: SEARCH SCREEN
// ---------------------------------------------------------------------------

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> popularSearches = [
    "Full Body",
    "Muscle Builder",
    "Fat Burn",
    "Yoga",
    "HIIT",
    "Strength",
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
                  hintText: "Search programs...",
                  border: InputBorder.none,
                  icon: const Icon(FontAwesomeIcons.magnifyingGlass, size: 16, color: Colors.grey),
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
                  const Text(
                    'Popular Searches',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                children: popularSearches.map((term) => GestureDetector(
                  onTap: () {
                    setState(() {
                      _searchController.text = term;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(term),
                  ),
                )).toList(),
              ).animate().fadeIn(delay: 300.ms),
            ],

            if (_searchController.text.isNotEmpty) ...[
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: [
                    _buildSearchResult("30-Day Full Body Challenge", "30 Days • Intermediate"),
                    _buildSearchResult("Muscle Builder", "14 Days • Intermediate"),
                    _buildSearchResult("Fat Burn Boost", "8 Weeks • Advanced"),
                    _buildSearchResult("Yoga for Beginners", "21 Days • Beginner"),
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
        Navigator.pop(context);
      },
      child: Container(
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
                color: const Color(0xFFF09E47).withAlpha(_alphaFromOpacity(0.2)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.fitness_center, color: Color(0xFFF09E47)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 11: CREATE PROGRAM SCREEN
// ---------------------------------------------------------------------------

class CreateProgramScreen extends StatefulWidget {
  const CreateProgramScreen({super.key});

  @override
  State<CreateProgramScreen> createState() => _CreateProgramScreenState();
}

class _CreateProgramScreenState extends State<CreateProgramScreen> {
  final List<String> levels = ['Beginner', 'Intermediate', 'Advanced'];
  String selectedLevel = 'Intermediate';
  final TextEditingController nameController = TextEditingController();
  final TextEditingController durationController = TextEditingController();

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
          'Create Program',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Program Name', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'e.g., Muscle Builder',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text('Duration', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: durationController,
              decoration: InputDecoration(
                hintText: 'e.g., 30 Days',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Text('Level', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: levels.map((level) => GestureDetector(
                onTap: () => setState(() => selectedLevel = level),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: selectedLevel == level ? const Color(0xFFF09E47) : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    level,
                    style: TextStyle(
                      color: selectedLevel == level ? Colors.white : Colors.grey[700],
                    ),
                  ),
                ),
              )).toList(),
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
                  backgroundColor: const Color(0xFFF09E47),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text('Create Program', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 12: SETTINGS SCREEN
// ---------------------------------------------------------------------------

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSettingsSwitch('Notifications', true),
          _buildSettingsSwitch('Workout Reminders', true),
          _buildSettingsSwitch('Sound Effects', false),
          const Divider(height: 32),
          _buildSettingsOption('Units', 'Metric'),
          _buildSettingsOption('Rest Timer', '60 seconds'),
          _buildSettingsOption('Language', 'English'),
          const Divider(height: 32),
          _buildSettingsOption('Privacy Policy'),
          _buildSettingsOption('Terms of Service'),
          _buildSettingsOption('About', 'Version 1.0.0'),
        ],
      ),
    );
  }

  Widget _buildSettingsSwitch(String title, bool value) {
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
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          Switch(
            value: value,
            onChanged: (v) {},
            activeThumbColor: const Color(0xFFF09E47),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsOption(String title, [String? value]) {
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
          Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
          if (value != null)
            Row(
              children: [
                Text(value, style: const TextStyle(color: Color(0xFFF09E47))),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            )
          else
            const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}