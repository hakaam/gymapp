import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Enums following naming conventions (lowercase properties)
enum DifficultyLevel { beginner, intermediate, advanced }

enum WorkoutStatus { pending, completed, skipped }

// ---------------------------------------------------------------------------
// SCREEN 1: WORKOUT TRACKER (Initial Screen)
// ---------------------------------------------------------------------------

class WorkoutTrackerScreen extends StatelessWidget {
  const WorkoutTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryPurple = Color(0xFF9D65FF);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.of(context).maybePop(), // Fully working back button
        ).animate().fadeIn().slideX(begin: -0.5),
        title: Text(
          "Workout Tracker",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.insights_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProgressInsightsScreen())),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9), // Uniform screen-level padding
        child: Column(
          children: [
            // Workout Progress Chart
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Weekly Activity", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 150,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [FlSpot(0, 2), FlSpot(1, 1.5), FlSpot(2, 4), FlSpot(3, 3), FlSpot(4, 5), FlSpot(5, 4)],
                            isCurved: true,
                            color: primaryPurple,
                            barWidth: 4,
                            belowBarData: BarAreaData(show: true, color: primaryPurple.withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 2),

            // Schedule Banner
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: primaryPurple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_month, color: primaryPurple),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text("Today's Workout Schedule", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  ),
                  TextButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutScheduleScreen())),
                    child: const Text("Check"),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 3),

            // Training Categories
            _SectionHeader(title: "Choose Training", onSeeAll: () {}),
            _TrainingCategoryCard(
              title: "Full Body Workout",
              subtitle: "11 Exercises | 32 mins",
              color: primaryPurple,
              img: "https://images.unsplash.com/photo-1541534741688-6078c6bfb5c5?w=400",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutDetailsScreen())),
            ),
            _TrainingCategoryCard(
              title: "Lower Body Focus",
              subtitle: "8 Exercises | 25 mins",
              color: Colors.pinkAccent,
              img: "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=400",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutDetailsScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: WORKOUT DETAILS
// ---------------------------------------------------------------------------

class WorkoutDetailsScreen extends StatelessWidget {
  const WorkoutDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Info", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network("https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=800", height: 200, width: double.infinity, fit: BoxFit.cover),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _DetailMetric(icon: Icons.timer_outlined, label: "32 min"),
                      _DetailMetric(icon: Icons.local_fire_department_outlined, label: "320 kcal"),
                      _DetailMetric(icon: Icons.fitness_center_outlined, label: "11 exercises"),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn().slideY(begin: 0.2),

            const SizedBox(height: 2),
            _SectionHeader(title: "Exercises", onSeeAll: () {}),

            _ExerciseTile(
              title: "Jumping Jacks",
              reps: "x 20",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExerciseGuideScreen())),
            ),
            _ExerciseTile(
              title: "Dumbbell Press",
              reps: "3 Sets x 12",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExerciseGuideScreen())),
            ),
            _ExerciseTile(
              title: "Mountain Climbers",
              reps: "x 30",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExerciseGuideScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: EXERCISE GUIDE
// ---------------------------------------------------------------------------

class ExerciseGuideScreen extends StatelessWidget {
  const ExerciseGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("How to Perform", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network("https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=800", height: 220, width: double.infinity, fit: BoxFit.cover),
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Jumping Jacks", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("Difficulty: Beginner", style: GoogleFonts.poppins(color: Colors.grey)),
                  const SizedBox(height: 16),
                  Text("Description", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    "A jumping jack, also known as a star jump, is a physical jumping exercise performed by jumping to a position with the legs spread wide.",
                    style: GoogleFonts.poppins(color: Colors.grey, height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _StepItem(num: "01", text: "Stand upright with your legs together and arms at your sides."),
            _StepItem(num: "02", text: "Bend your knees slightly and jump into the air."),
            _StepItem(num: "03", text: "As you jump, spread your legs to be about shoulder-width apart."),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Got it"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WORKOUT SCHEDULE
// ---------------------------------------------------------------------------

class WorkoutScheduleScreen extends StatelessWidget {
  const WorkoutScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Schedule", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Horizontal Date Picker
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(7, (index) {
                  bool isSelected = index == 3;
                  return Container(
                    width: 60,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF9D65FF) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
                    ),
                    child: Column(
                      children: [
                        Text("Oct", style: TextStyle(color: isSelected ? Colors.white70 : Colors.grey, fontSize: 10)),
                        Text("${20 + index}", style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                }),
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 24),

            _ScheduleTimelineTile(time: "07:30 AM", title: "Ab Workout", status: WorkoutStatus.completed),
            _ScheduleTimelineTile(time: "09:00 AM", title: "Upper Body Training", status: WorkoutStatus.pending),
            _ScheduleTimelineTile(time: "03:00 PM", title: "Lower Body Workout", status: WorkoutStatus.pending),
            _ScheduleTimelineTile(time: "06:00 PM", title: "Cardio Yoga", status: WorkoutStatus.pending),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: PROGRESS INSIGHTS
// ---------------------------------------------------------------------------

class ProgressInsightsScreen extends StatelessWidget {
  const ProgressInsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Progress Insights", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Calories Burned (Weekly)", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _makeGroupData(0, 10),
                          _makeGroupData(1, 15),
                          _makeGroupData(2, 8),
                          _makeGroupData(3, 12),
                          _makeGroupData(4, 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 24),
            _SectionHeader(title: "Statistics", onSeeAll: () {}),

            Row(
              children: [
                Expanded(child: _StatMetricBox(label: "Avg. Heart Rate", val: "72 bpm", color: Colors.redAccent)),
                const SizedBox(width: 8),
                Expanded(child: _StatMetricBox(label: "Active Days", val: "5 days", color: Colors.blueAccent)),
              ],
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 16),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Expert Tip", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text("You're burning 15% more calories than last week!", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, color: const Color(0xFF9D65FF), width: 16, borderRadius: BorderRadius.circular(4))
    ]);
  }
}

// ---------------------------------------------------------------------------
// UI HELPER COMPONENTS
// ---------------------------------------------------------------------------

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAll;
  const _SectionHeader({required this.title, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
          Text("See more", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

class _TrainingCategoryCard extends StatelessWidget {
  final String title, subtitle, img;
  final Color color;
  final VoidCallback onTap;

  const _TrainingCategoryCard({required this.title, required this.subtitle, required this.color, required this.img, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(subtitle, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                    child: Text("View more", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.network(img, width: 80, height: 80, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  const _DetailMetric({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey, size: 24),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  final String title, reps;
  final VoidCallback onTap;
  const _ExerciseTile({required this.title, required this.reps, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
      ),
      child: ListTile(
        onTap: onTap,
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(width: 50, height: 50, color: Colors.grey.withValues(alpha: 0.1), child: const Icon(Icons.play_circle_fill, color: Color(0xFF9D65FF))),
        ),
        title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(reps, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final String num, text;
  const _StepItem({required this.num, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(num, style: const TextStyle(color: Color(0xFF9D65FF), fontWeight: FontWeight.bold)),
          const SizedBox(width: 16),
          Expanded(child: Text(text, style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey))),
        ],
      ),
    );
  }
}

class _ScheduleTimelineTile extends StatelessWidget {
  final String time, title;
  final WorkoutStatus status;
  const _ScheduleTimelineTile({required this.time, required this.title, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Text(time, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
          const SizedBox(width: 16),
          Expanded(child: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14))),
          Icon(status == WorkoutStatus.completed ? Icons.check_circle : Icons.radio_button_unchecked, color: status == WorkoutStatus.completed ? Colors.green : Colors.grey),
        ],
      ),
    );
  }
}

class _StatMetricBox extends StatelessWidget {
  final String label, val;
  final Color color;
  const _StatMetricBox({required this.label, required this.val, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withValues(alpha: 0.1))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(val, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
        ],
      ),
    );
  }
}