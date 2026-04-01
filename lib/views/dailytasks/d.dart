import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// DATA MODELS & ENUMS
// ---------------------------------------------------------------------------

enum WorkoutLevel {
  beginner,
  intermediate,
  expert,
}

const String kMaleProfileImg = "https://randomuser.me/api/portraits/men/11.jpg";

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY TASK (Main Entry)
// ---------------------------------------------------------------------------

class DailyTaskScreen extends StatefulWidget {
  const DailyTaskScreen({super.key});

  @override
  State<DailyTaskScreen> createState() => _DailyTaskScreenState();
}

class _DailyTaskScreenState extends State<DailyTaskScreen> {
  final List<Map<String, String>> _days = [
    {'day': 'Sun', 'date': '20'},
    {'day': 'Mon', 'date': '21'},
    {'day': 'Tue', 'date': '22'},
    {'day': 'Wed', 'date': '23'},
    {'day': 'Thu', 'date': '24'},
    {'day': 'Fri', 'date': '25'},
    {'day': 'Sat', 'date': '26'},
  ];

  String _activeDate = '23';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                )
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.black),
              onPressed: () {
                if (Navigator.canPop(context)) Navigator.pop(context);
              },
            ),
          ),
        ).animate().scale(),
        title: Text(
          "Daily Task",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ).animate().fadeIn(delay: 200.ms),
        actions: [
          IconButton(
            icon: const CircleAvatar(
              radius: 15,
              backgroundImage: NetworkImage(kMaleProfileImg),
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CommunityLeaderboardScreen()),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 9.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            // Calendar Strip
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _days.length,
                itemBuilder: (context, index) {
                  final day = _days[index];
                  bool isActive = day['date'] == _activeDate;
                  return GestureDetector(
                    onTap: () => setState(() => _activeDate = day['date']!),
                    child: Container(
                      width: 60,
                      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? const Color(0xFF6C5CE7) : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            day['day']!,
                            style: GoogleFonts.poppins(
                              color: isActive ? Colors.white : Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            day['date']!,
                            style: GoogleFonts.poppins(
                              color: isActive ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ).animate().scale(delay: (index * 50).ms),
                  );
                },
              ),
            ),
            const SizedBox(height: 2),
            _buildSectionHeader("Workouts for you"),
            const SizedBox(height: 2),
            _WorkoutTaskCard(
              title: "Cardio Exercise",
              time: "10 mins",
              kcal: "50 Kcal",
              img: "https://plus.unsplash.com/premium_photo-1663036285669-b4de0dc8e41e?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseDetailScreen())),
            ),
            _WorkoutTaskCard(
              title: "Strength Power",
              time: "25 mins",
              kcal: "120 Kcal",
              img: "https://plus.unsplash.com/premium_photo-1661311875266-06abbc7f3307?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseDetailScreen())),
            ),
            _WorkoutTaskCard(
              title: "Full Body Blast",
              time: "40 mins",
              kcal: "210 Kcal",
              img: "https://plus.unsplash.com/premium_photo-1664298832416-3016045d2fd7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseDetailScreen())),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            "Show All",
            style: GoogleFonts.poppins(color: const Color(0xFF6C5CE7), fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _WorkoutTaskCard extends StatelessWidget {
  final String title;
  final String time;
  final String kcal;
  final String img;
  final VoidCallback onTap;

  const _WorkoutTaskCard({
    required this.title,
    required this.time,
    required this.kcal,
    required this.img,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 160,
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
        ),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black.withValues(alpha: 0.8), Colors.transparent],
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        _Badge(icon: Icons.timer, text: time),
                        const SizedBox(width: 10),
                        _Badge(icon: FontAwesomeIcons.fire, text: kcal),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(color: Color(0xFF6C5CE7), shape: BoxShape.circle),
                child: const Icon(Icons.play_arrow, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: EXERCISE DETAILS
// ---------------------------------------------------------------------------

class ExerciseDetailScreen extends StatelessWidget {
  const ExerciseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 270,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage("https://plus.unsplash.com/premium_photo-1663133414797-bf81461b5daa?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ).animate().fadeIn(),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -1,
                  child: Container(
                    height: 30,
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Cardio Exercise", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
                      const Icon(Icons.favorite_border),
                    ],
                  ).animate().fadeIn().slideX(),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const CircleAvatar(radius: 12, backgroundImage: NetworkImage(kMaleProfileImg)),
                      const SizedBox(width: 8),
                      Text("By Alex Statham", style: GoogleFonts.poppins(color: Colors.grey, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _StatBox(icon: Icons.timer_outlined, label: "Time", value: "10 mins"),
                      const SizedBox(width: 14),
                      _StatBox(icon: FontAwesomeIcons.fire, label: "Burn", value: "50 Kcal"),
                    ],
                  ).animate().fadeIn(delay: 300.ms),
                  const SizedBox(height: 7),
                  Text("Plan Summary", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 5),
                  _ExerciseItem(
                    title: "Jumping Jacks",
                    sub: "Warm up your body",
                    img: "https://plus.unsplash.com/premium_photo-1664298832416-3016045d2fd7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseActionScreen())),
                  ),
                  _ExerciseItem(
                    title: "High Knees",
                    sub: "Improve agility",
                    img: "https://plus.unsplash.com/premium_photo-1664298193405-b68cd4d1f33c?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseActionScreen())),
                  ),
                  _ExerciseItem(
                    title: "Burpees",
                    sub: "Full body strength",
                    img: "https://plus.unsplash.com/premium_photo-1661311875266-06abbc7f3307?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseActionScreen())),
                  ),_ExerciseItem(
                    title: "Jumping Jacks",
                    sub: "Warm up your body",
                    img: "https://plus.unsplash.com/premium_photo-1664298832416-3016045d2fd7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseActionScreen())),
                  ),
                  _ExerciseItem(
                    title: "High Knees",
                    sub: "Improve agility",
                    img: "https://plus.unsplash.com/premium_photo-1664298193405-b68cd4d1f33c?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseActionScreen())),
                  ),
                  _ExerciseItem(
                    title: "Burpees",
                    sub: "Full body strength",
                    img: "https://plus.unsplash.com/premium_photo-1661311875266-06abbc7f3307?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ExerciseActionScreen())),
                  ),
                  const SizedBox(height: 20),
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
// SCREEN 3: EXERCISE ACTION
// ---------------------------------------------------------------------------

class ExerciseActionScreen extends StatelessWidget {
  const ExerciseActionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF6C5CE7),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage("https://plus.unsplash.com/premium_photo-1663133467087-f9366c892704?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40), bottomRight: Radius.circular(40)),
              ),
              child: SafeArea(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(icon: const Icon(Icons.close, color: Colors.black), onPressed: () => Navigator.pop(context)),
                    ),
                  ),
                ),
              ),
            ).animate().fadeIn(),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Jumping Jacks", style: GoogleFonts.poppins(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text("Step 1: Spread your legs and clap above.", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 30),
                  Text("00:45", style: GoogleFonts.poppins(color: Colors.white, fontSize: 60, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ControlBtn(icon: Icons.skip_previous, onTap: () {}),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutCompletionScreen())),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                          child: const Icon(Icons.pause, color: Color(0xFF6C5CE7), size: 30),
                        ),
                      ),
                      const SizedBox(width: 20),
                      _ControlBtn(icon: Icons.skip_next, onTap: () {}),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: WORKOUT COMPLETION (New)
// ---------------------------------------------------------------------------

class WorkoutCompletionScreen extends StatelessWidget {
  const WorkoutCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const FaIcon(FontAwesomeIcons.award, size: 100, color: Colors.amber).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
            const SizedBox(height: 30),
            Text("Workout Completed!", style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black)),
            const SizedBox(height: 10),
            Text("You've done a great job today. Keep consistency to reach your goals.", textAlign: TextAlign.center, style: GoogleFonts.poppins(color: Colors.grey)),
            const SizedBox(height: 40),
            Row(
              children: [
                _SummaryCard(label: "Time", val: "10m"),
                _SummaryCard(label: "Kcal", val: "52"),
                _SummaryCard(label: "Heart", val: "128"),
              ],
            ),
            const Spacer(),
            Container(
              width: double.infinity,
              height: 55,
              margin: const EdgeInsets.symmetric(horizontal: 7),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C5CE7), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WorkoutStatsScreen())),
                child: Text("Check Statistics", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
              child: Text("Back to Home", style: GoogleFonts.poppins(color: Colors.grey, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: WORKOUT STATS (New)
// ---------------------------------------------------------------------------

class WorkoutStatsScreen extends StatelessWidget {
  const WorkoutStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Text("Performance Insights", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              height: 250,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Calories Burned", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                      Text("Weekly", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: const [FlSpot(0, 1), FlSpot(1, 3), FlSpot(2, 2), FlSpot(3, 5), FlSpot(4, 3.5), FlSpot(5, 4), FlSpot(6, 6)],
                            isCurved: true,
                            color: const Color(0xFF6C5CE7),
                            barWidth: 4,
                            belowBarData: BarAreaData(show: true, color: const Color(0xFF6C5CE7).withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _FullStatCard(title: "Active Time", val: "4.5h", icon: Icons.bolt, color: Colors.orange),
                _FullStatCard(title: "Avg Heart", val: "112", icon: Icons.favorite, color: Colors.red),
              ],
            ),
            Row(
              children: [
                _FullStatCard(title: "Workouts", val: "12", icon: Icons.fitness_center, color: Colors.blue),
                _FullStatCard(title: "Steps", val: "8.4k", icon: Icons.directions_walk, color: Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: COMMUNITY LEADERBOARD (New)
// ---------------------------------------------------------------------------

class CommunityLeaderboardScreen extends StatelessWidget {
  const CommunityLeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.black), onPressed: () => Navigator.pop(context)),
        title: Text("Leaderboard", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF6C5CE7),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _RankAvatar(name: "John", rank: "2", pts: "1250", img: "https://randomuser.me/api/portraits/men/32.jpg"),
                _RankAvatar(name: "You", rank: "1", pts: "1480", img: kMaleProfileImg, isMe: true),
                _RankAvatar(name: "Sara", rank: "3", pts: "1100", img: "https://randomuser.me/api/portraits/women/44.jpg"),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: 10,
              itemBuilder: (context, index) {
                return _LeaderboardRow(rank: index + 4);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SHARED CUSTOM WIDGETS
// ---------------------------------------------------------------------------

class _Badge extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Badge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 4),
          Text(text, style: GoogleFonts.poppins(color: Colors.white, fontSize: 11)),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _StatBox({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: const Color(0xFFF0EFFF), borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Color(0xFF6C5CE7), shape: BoxShape.circle), child: Icon(icon, size: 14, color: Colors.white)),
            const SizedBox(width: 10),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
              Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold)),
            ]),
          ],
        ),
      ),
    );
  }
}

class _ExerciseItem extends StatelessWidget {
  final String title;
  final String sub;
  final String img;
  final VoidCallback onTap;

  const _ExerciseItem({required this.title, required this.sub, required this.img, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 5)],
        ),
        child: Row(
          children: [
            ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(img, width: 50, height: 50, fit: BoxFit.cover)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
              Text(sub, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
            ])),
            const Icon(Icons.play_circle_fill, color: Color(0xFF6C5CE7), size: 30),
          ],
        ),
      ),
    ).animate().fadeIn().slideX();
  }
}

class _ControlBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _ControlBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(icon: Icon(icon, color: Colors.white, size: 35), onPressed: onTap);
  }
}

class _SummaryCard extends StatelessWidget {
  final String label;
  final String val;
  const _SummaryCard({required this.label, required this.val});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
        child: Column(children: [
          Text(val, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
        ]),
      ),
    );
  }
}

class _FullStatCard extends StatelessWidget {
  final String title;
  final String val;
  final IconData icon;
  final Color color;

  const _FullStatCard({required this.title, required this.val, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(7),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle), child: Icon(icon, color: color, size: 20)),
            const SizedBox(height: 15),
            Text(val, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
            Text(title, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _RankAvatar extends StatelessWidget {
  final String name;
  final String rank;
  final String pts;
  final String img;
  final bool isMe;

  const _RankAvatar({required this.name, required this.rank, required this.pts, required this.img, this.isMe = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            CircleAvatar(radius: isMe ? 40 : 30, backgroundImage: NetworkImage(img), backgroundColor: Colors.white, child: isMe ? Container(decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.amber, width: 3))) : null),
            CircleAvatar(radius: 12, backgroundColor: Colors.amber, child: Text(rank, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white))),
          ],
        ),
        const SizedBox(height: 10),
        Text(name, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
        Text("$pts pts", style: GoogleFonts.poppins(color: Colors.white70, fontSize: 11)),
      ],
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final int rank;
  const _LeaderboardRow({required this.rank});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.withValues(alpha: 0.1))),
      child: Row(
        children: [
          Text("#$rank", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(width: 15),
          const CircleAvatar(radius: 20, backgroundImage: NetworkImage("https://randomuser.me/api/portraits/lego/1.jpg")),
          const SizedBox(width: 15),
          Expanded(child: Text("Gym Enthusiast", style: GoogleFonts.poppins(fontWeight: FontWeight.w600))),
          Text("${1000 - rank * 10} pts", style: GoogleFonts.poppins(color: const Color(0xFF6C5CE7), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}