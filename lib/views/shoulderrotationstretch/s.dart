import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Enums following the requested naming convention
enum AppointmentTime { morning, afternoon, evening }

enum IntensityLevel { beginner, intermediate, advanced }

// ---------------------------------------------------------------------------
// SCREEN 1: SHOULDER ROTATION STRETCH (Exercise Detail)
// ---------------------------------------------------------------------------

class ShoulderRotationStretchScreen extends StatelessWidget {
  const ShoulderRotationStretchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.of(context).pop(), // Functional back button
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.5),
        title: Text(
          "Exercise Details",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(duration: 500.ms),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14), // Uniform screen-level padding
        child: Column(
          children: [
            // Video Preview Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.network(
                          'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?q=80&w=1000',
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white.withValues(alpha: 0.9),
                          radius: 30,
                          child: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 40),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Shoulder Rotation Stretch",
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "Focus: Mobility & Flexibility",
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).scale(),

            const SizedBox(height: 16),

            // Instruction Steps
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Instructions", style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                Text("4 Steps", style: GoogleFonts.poppins(fontSize: 12, color: Colors.blueAccent)),
              ],
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 12),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.2,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: [
                _InstructionCard(title: "Stand Tall", desc: "Feet shoulder-width apart.", icon: Icons.accessibility, color: Colors.blue.shade50),
                _InstructionCard(title: "Raise Arm", desc: "Keep it parallel to floor.", icon: Icons.pan_tool, color: Colors.green.shade50),
                _InstructionCard(title: "Rotate", desc: "Small circular motions.", icon: Icons.sync, color: Colors.orange.shade50),
                _InstructionCard(title: "Reverse", desc: "Switch directions after 10.", icon: Icons.settings_backup_restore, color: Colors.purple.shade50),
              ],
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SpecialistProfileScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Consult Specialist", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: SPECIALIST PROFILE (Trainer Profile)
// ---------------------------------------------------------------------------

class SpecialistProfileScreen extends StatefulWidget {
  const SpecialistProfileScreen({super.key});

  @override
  State<SpecialistProfileScreen> createState() => SpecialistProfileScreenState();
}

class SpecialistProfileScreenState extends State<SpecialistProfileScreen> {
  int selectedDateIndex = 1;
  AppointmentTime selectedTime = AppointmentTime.morning;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Specialist Profile", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Profile Header
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network('https://randomuser.me/api/portraits/men/11.jpg', height: 100, width: 100, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Dr. Evelyn Reed", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
                        Text("Sports Injury Specialist", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.orange, size: 16),
                            Text(" 4.9", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                            Text(" (120+ Reviews)", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().slideX(),

            const SizedBox(height: 16),

            // Statistics Row
            Row(
              children: [
                _StatItem(label: "Patients", value: "3.5k", color: Colors.blue),
                _StatItem(label: "Experience", value: "12 yrs", color: Colors.green),
                _StatItem(label: "Rating", value: "4.9", color: Colors.orange),
              ],
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 24),

            // Appointment Scheduler
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Select Schedule", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) => _DateChip(
                      index: index,
                      day: ["Mon", "Tue", "Wed", "Thu"][index],
                      date: (12 + index).toString(),
                      isSelected: selectedDateIndex == index,
                      onTap: () => setState(() => selectedDateIndex = index),
                    )),
                  ),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _TimeChip(label: "Morning", time: AppointmentTime.morning, selected: selectedTime, onTap: (t) => setState(() => selectedTime = t)),
                      _TimeChip(label: "Afternoon", time: AppointmentTime.afternoon, selected: selectedTime, onTap: (t) => setState(() => selectedTime = t)),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PerformanceStatsScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Book Appointment", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: PERFORMANCE STATS (Chart Screen)
// ---------------------------------------------------------------------------

class PerformanceStatsScreen extends StatelessWidget {
  const PerformanceStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Progress", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            // Chart Card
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
                  Text("Calories Burned", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _barGroup(0, 12, Colors.blue),
                          _barGroup(1, 15, Colors.blue),
                          _barGroup(2, 8, Colors.orange),
                          _barGroup(3, 18, Colors.blue),
                          _barGroup(4, 10, Colors.blue),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 16),

            // Statistics Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.4,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: [
                _CompactStatCard(label: "Steps", value: "8,432", icon: Icons.directions_walk, color: Colors.indigo),
                _CompactStatCard(label: "Sleep", value: "7.5h", icon: Icons.nightlight_round, color: Colors.purple),
                _CompactStatCard(label: "Water", value: "2.4L", icon: Icons.water_drop, color: Colors.blue),
                _CompactStatCard(label: "Workouts", value: "12", icon: Icons.fitness_center, color: Colors.orange),
              ],
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 24),

            // Next Plan Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const CircleAvatar(backgroundColor: Colors.white24, child: Icon(Icons.bolt, color: Colors.amber)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Next Milestone", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                        Text("Complete 5 more yoga sessions", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).slideX(),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutPlanOverviewScreen())),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Colors.black12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("View Workout Plan", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _barGroup(int x, double y, Color color) {
    return BarChartGroupData(x: x, barRods: [BarChartRodData(toY: y, color: color, width: 16, borderRadius: BorderRadius.circular(4))]);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WORKOUT PLAN OVERVIEW
// ---------------------------------------------------------------------------

class WorkoutPlanOverviewScreen extends StatelessWidget {
  const WorkoutPlanOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Plan", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios, size: 20), onPressed: () => Navigator.pop(context)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // Header Card
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF6366F1), Color(0xFFA855F7)]),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Full Body Strength", style: GoogleFonts.poppins(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text("8 Weeks • Intermediate", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 20),
                const LinearProgressIndicator(value: 0.4, backgroundColor: Colors.white24, valueColor: AlwaysStoppedAnimation(Colors.white)),
                const SizedBox(height: 8),
                Text("40% Completed", style: GoogleFonts.poppins(color: Colors.white, fontSize: 12)),
              ],
            ),
          ).animate().fadeIn().scale(),

          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7),
            child: Text("Today's Routine", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),

          _WorkoutExerciseTile(title: "Push Ups", sets: "3 Sets", reps: "15 Reps", icon: FontAwesomeIcons.bolt, completed: true),
          _WorkoutExerciseTile(title: "Squats", sets: "4 Sets", reps: "12 Reps", icon: FontAwesomeIcons.personFalling, completed: true),
          _WorkoutExerciseTile(title: "Plank", sets: "3 Sets", reps: "60 Sec", icon: FontAwesomeIcons.clock, completed: false),
          _WorkoutExerciseTile(title: "Burpees", sets: "2 Sets", reps: "10 Reps", icon: FontAwesomeIcons.fire, completed: false),

          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookingSuccessScreen())),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("Start Workout", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ).animate().fadeIn(delay: 600.ms),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: BOOKING SUCCESS SCREEN
// ---------------------------------------------------------------------------

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle, color: Colors.green, size: 80),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

            const SizedBox(height: 24),
            Text("Session Booked!", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Your appointment with Dr. Evelyn Reed is confirmed for Monday, 12th at 09:00 AM.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
            ),

            const SizedBox(height: 40),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.black12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, size: 20, color: Colors.blueAccent),
                  const SizedBox(width: 16),
                  Text("Add to Calendar", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  const Spacer(),
                  const Icon(Icons.arrow_forward_ios, size: 14),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),

            const SizedBox(height: 60),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Go to Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// REUSABLE UI COMPONENTS
// ---------------------------------------------------------------------------

class _InstructionCard extends StatelessWidget {
  final String title;
  final String desc;
  final IconData icon;
  final Color color;

  const _InstructionCard({required this.title, required this.desc, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: Colors.black87),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(desc, style: GoogleFonts.poppins(fontSize: 10, color: Colors.black54)),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatItem({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
            Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  final int index;
  final String day;
  final String date;
  final bool isSelected;
  final VoidCallback onTap;

  const _DateChip({required this.index, required this.day, required this.date, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black : Colors.grey.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(day, style: GoogleFonts.poppins(color: isSelected ? Colors.white70 : Colors.grey, fontSize: 10)),
            Text(date, style: GoogleFonts.poppins(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class _TimeChip extends StatelessWidget {
  final String label;
  final AppointmentTime time;
  final AppointmentTime selected;
  final Function(AppointmentTime) onTap;

  const _TimeChip({required this.label, required this.time, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isSelected = time == selected;
    return GestureDetector(
      onTap: () => onTap(time),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? Colors.blueAccent : Colors.black12),
        ),
        child: Text(label, style: GoogleFonts.poppins(color: isSelected ? Colors.blueAccent : Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _CompactStatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _CompactStatCard({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: color.withValues(alpha: 0.1), radius: 15, child: Icon(icon, size: 14, color: color)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
              Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }
}

class _WorkoutExerciseTile extends StatelessWidget {
  final String title;
  final String sets;
  final String reps;
  final IconData icon;
  final bool completed;

  const _WorkoutExerciseTile({required this.title, required this.sets, required this.reps, required this.icon, required this.completed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(12)),
          child: FaIcon(icon, size: 18, color: Colors.indigo),
        ),
        title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text("$sets • $reps", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
        trailing: Icon(completed ? Icons.check_circle : Icons.radio_button_unchecked, color: completed ? Colors.green : Colors.grey),
      ),
    );
  }
}