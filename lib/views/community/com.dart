import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// ---------------------------------------------------------------------------
// ENUMS & MODELS
// ---------------------------------------------------------------------------

enum ExerciseIntensity { low, moderate, high }

class ForumPost {
  final String authorName;
  final String authorImage;
  final String content;
  final int likes;
  final int comments;
  final int views;
  final bool isFeatured;

  ForumPost({
    required this.authorName,
    required this.authorImage,
    required this.content,
    required this.likes,
    required this.comments,
    required this.views,
    this.isFeatured = false,
  });
}

class ChallengeItem {
  final String title;
  final String subtitle;
  final String imageUrl;

  ChallengeItem({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}

class WorkoutTask {
  final String title;
  final String duration;
  final ExerciseIntensity intensity;
  final Color themeColor;

  WorkoutTask({
    required this.title,
    required this.duration,
    required this.intensity,
    required this.themeColor,
  });
}

class LeaderboardUser {
  final String name;
  final String rank;
  final int points;
  final bool isUp;

  LeaderboardUser({
    required this.name,
    required this.rank,
    required this.points,
    required this.isUp,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: COMMUNITY (Discussion & Challenges)
// ---------------------------------------------------------------------------

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => CommunityScreenState();
}

class CommunityScreenState extends State<CommunityScreen> {
  int selectedTab = 0; // 0 = Discussion, 1 = Challenges

  final List<ForumPost> posts = [
    ForumPost(
      authorName: "Madison",
      authorImage: "https://randomuser.me/api/portraits/men/11.jpg",
      content: "Lorem ipsum dolor sit amet consectetur. Tortor aenean suspendisse pretium nunc non facilisi.",
      likes: 30254,
      comments: 12254,
      views: 1254,
      isFeatured: true,
    ),
    ForumPost(
      authorName: "David Lewis",
      authorImage: "https://randomuser.me/api/portraits/men/11.jpg",
      content: "Strategies for improving flexibility and joint mobility to prevent injuries during HIIT sessions.",
      likes: 1540,
      comments: 320,
      views: 5000,
    ),
    ForumPost(
      authorName: "Sophia Miller",
      authorImage: "https://randomuser.me/api/portraits/women/22.jpg",
      content: "Best pre-workout meals for maximizing energy and endurance during strength training sessions?",
      likes: 2840,
      comments: 412,
      views: 6200,
    ),
    ForumPost(
      authorName: "James Carter",
      authorImage: "https://randomuser.me/api/portraits/men/45.jpg",
      content: "How often should beginners train each muscle group per week for optimal growth?",
      likes: 1985,
      comments: 289,
      views: 4100,
    ),
    ForumPost(
      authorName: "Olivia Brown",
      authorImage: "https://randomuser.me/api/portraits/women/33.jpg",
      content: "Sharing my 12-week fat loss journey – consistency and calorie tracking made all the difference!",
      likes: 8420,
      comments: 965,
      views: 15400,
      isFeatured: true,
    ),
    ForumPost(
      authorName: "Ethan Wilson",
      authorImage: "https://randomuser.me/api/portraits/men/18.jpg",
      content: "Tips to improve deadlift form and avoid lower back strain. What worked for you?",
      likes: 3210,
      comments: 540,
      views: 7200,
    ),
    ForumPost(
      authorName: "Ava Thompson",
      authorImage: "https://randomuser.me/api/portraits/women/52.jpg",
      content: "Morning workouts vs evening workouts – which one gives better results?",
      likes: 2750,
      comments: 610,
      views: 8300,
    ),
    ForumPost(
      authorName: "Liam Anderson",
      authorImage: "https://randomuser.me/api/portraits/men/55.jpg",
      content: "Recovery hacks: foam rolling, stretching, and sleep optimization for faster muscle repair.",
      likes: 4325,
      comments: 788,
      views: 9800,
    ),
    ForumPost(
      authorName: "Mia Roberts",
      authorImage: "https://randomuser.me/api/portraits/women/41.jpg",
      content: "Plant-based diet for athletes – protein sources and meal planning tips.",
      likes: 3890,
      comments: 502,
      views: 7600,
    ),
    ForumPost(
      authorName: "Noah Bennett",
      authorImage: "https://randomuser.me/api/portraits/men/60.jpg",
      content: "What’s your favorite HIIT workout routine for burning maximum calories in 30 minutes?",
      likes: 2560,
      comments: 430,
      views: 6900,
    ),
  ];

  final List<ChallengeItem> challenges = [
    ChallengeItem(
      title: "Cycling Challenge",
      subtitle: "Lorem ipsum Dolor Sit Amet Consectetur.",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663133850602-256c79e0af99?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    ChallengeItem(
      title: "Power Squat",
      subtitle: "Magnis Pellentesque Felis Ullamcorper Imperdiet.",
      imageUrl: "https://plus.unsplash.com/premium_photo-1658506875022-90a042b6c68b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    ChallengeItem(
      title: "Morning Run Challenge",
      subtitle: "Build stamina with daily 5KM morning runs.",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663090429784-50fe3a9aa1c6?q=80&w=1469&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    ChallengeItem(
      title: "Plank Master",
      subtitle: "Increase core strength with progressive plank holds.",
      imageUrl: "https://plus.unsplash.com/premium_photo-1663088732613-160542963c69?q=80&w=698&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    ChallengeItem(
      title: "HIIT Burn",
      subtitle: "High intensity workouts to maximize calorie burn.",
      imageUrl: "https://plus.unsplash.com/premium_photo-1664298832416-3016045d2fd7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    ChallengeItem(
      title: "Push-Up Pro",
      subtitle: "Improve upper body strength with daily push-ups.",
      imageUrl: "https://plus.unsplash.com/premium_photo-1667516689955-5fe32b8b54df?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    ),
    ChallengeItem(
      title: "Yoga Flex",
      subtitle: "Enhance flexibility and balance in 30 days.",
      imageUrl: "https://images.unsplash.com/photo-1552196563-55cd4e45efb3?q=80&w=500",
    ),
    ChallengeItem(
      title: "Step Count Challenge",
      subtitle: "Reach 10,000 steps daily for better health.",
      imageUrl: "https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?q=80&w=500",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          "Community",
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.chartLine, size: 18, color: Colors.black),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FitnessStatsScreen())),
          ),
          const SizedBox(width: 8),
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FA),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  _buildTabBtn("Discussion", 0),
                  _buildTabBtn("Challenges", 1),
                ],
              ),
            ),
            Expanded(
              child: selectedTab == 0 ? _buildDiscussionList() : _buildChallengesList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBtn(String label, int index) {
    bool isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFD0FD3E) : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.black, fontSize: 13),
          ),
        ),
      ),
    );
  }

  Widget _buildDiscussionList() {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: post.isFeatured ? const Color(0xFFD0FD3E) : Colors.grey.withValues(alpha: 0.1)),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                  ),
                  const SizedBox(width: 10),
                  Text(post.authorName, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                  const Spacer(),
                  if (post.isFeatured) const FaIcon(FontAwesomeIcons.crown, color: Color(0xFFD0FD3E), size: 14),
                ],
              ),
              const SizedBox(height: 8),
              Text(post.content, style: GoogleFonts.poppins(color: Colors.black87, fontSize: 13, height: 1.5)),
              const SizedBox(height: 7),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _interaction(FontAwesomeIcons.heart, "${post.likes}"),
                  _interaction(FontAwesomeIcons.comment, "${post.comments}"),
                  _interaction(FontAwesomeIcons.eye, "${post.views}"),
                ],
              )
            ],
          ),
        ).animate().fadeIn(delay: Duration(milliseconds: 100 * index)).slideX();
      },
    );
  }

  Widget _interaction(IconData icon, String label) {
    return Row(
      children: [
        FaIcon(icon, size: 12, color: Colors.grey),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildChallengesList() {
    return ListView.builder(
      itemCount: challenges.length,
      itemBuilder: (context, index) {
        final challenge = challenges[index];
        return GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const WeeklyChallengeScreen())),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(challenge.imageUrl, width: 80, height: 80, fit: BoxFit.cover),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(challenge.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(challenge.subtitle, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey), maxLines: 2),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
              ],
            ),
          ).animate().fadeIn(delay: Duration(milliseconds: 100 * index)).slideY(),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: WEEKLY CHALLENGE (Exercise List)
// ---------------------------------------------------------------------------

class WeeklyChallengeScreen extends StatelessWidget {
  const WeeklyChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Weekly Challenge", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.trophy, size: 18, color: Colors.black),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LeaderboardScreen())),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                image: const DecorationImage(
                  image: NetworkImage("https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  gradient: LinearGradient(
                    colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
                    begin: Alignment.bottomCenter, end: Alignment.topCenter,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("HIIT Explosive", style: GoogleFonts.poppins(color: const Color(0xFFD0FD3E), fontWeight: FontWeight.bold, fontSize: 20)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        _tag(FontAwesomeIcons.clock, "40m"),
                        const SizedBox(width: 10),
                        _tag(FontAwesomeIcons.fire, "450 kcal"),
                        const SizedBox(width: 10),
                        _tag(FontAwesomeIcons.bolt, "High"),
                      ],
                    )
                  ],
                ),
              ),
            ).animate().scale(),
            const SizedBox(height: 3),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Text("Workout Rounds", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 4),
            _buildTaskItem("Burpee Intervals", "05:00", ExerciseIntensity.high, Colors.orange),
            _buildTaskItem("Mountain Climbers", "03:00", ExerciseIntensity.high, Colors.redAccent),
            _buildTaskItem("Plank Hold", "02:00", ExerciseIntensity.moderate, Colors.blue),
            _buildTaskItem("Jump Squats", "04:00", ExerciseIntensity.high, Colors.deepPurpleAccent),
            _buildTaskItem("Cool Down Stretch", "10:00", ExerciseIntensity.low, Colors.teal),
            _buildTaskItem("Jumping Jacks", "03:30", ExerciseIntensity.moderate, Colors.green),
            _buildTaskItem("Push-Up Hold", "02:30", ExerciseIntensity.high, Colors.red),
            _buildTaskItem("Lunges", "04:00", ExerciseIntensity.moderate, Colors.indigo),
            _buildTaskItem("High Knees", "03:00", ExerciseIntensity.high, Colors.orangeAccent),
            _buildTaskItem("Side Plank", "02:00", ExerciseIntensity.moderate, Colors.cyan),
            _buildTaskItem("Breathing Exercise", "05:00", ExerciseIntensity.low, Colors.lightBlue),
          ],
        ),
      ),
    );
  }

  Widget _tag(IconData icon, String label) {
    return Row(
      children: [
        FaIcon(icon, size: 10, color: Colors.white70),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.poppins(color: Colors.white, fontSize: 11)),
      ],
    );
  }

  Widget _buildTaskItem(String title, String time, ExerciseIntensity intensity, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: FaIcon(FontAwesomeIcons.play, size: 14, color: color),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(time, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
            child: Text(intensity.name.toUpperCase(), style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: color)),
          )
        ],
      ),
    ).animate().fadeIn().slideX(begin: 0.2);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: FITNESS STATS (Charts & Progress)
// ---------------------------------------------------------------------------

class FitnessStatsScreen extends StatelessWidget {
  const FitnessStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Performance", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Calories Burned (Weekly)", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _makeGroup(0, 12),
                          _makeGroup(1, 18),
                          _makeGroup(2, 10),
                          _makeGroup(3, 22),
                          _makeGroup(4, 15),
                          _makeGroup(5, 19),
                          _makeGroup(6, 14),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().slideY(begin: 0.2),
            const SizedBox(height: 10),
            Row(
              children: [
                _statCard("Total Time", "12h 45m", FontAwesomeIcons.clock, Colors.blue),
                _statCard("Avg Heart", "125 bpm", FontAwesomeIcons.heartPulse, Colors.redAccent),
              ],
            ),
            _statCardLong("Active Sessions", "24 Workouts", FontAwesomeIcons.personRunning, const Color(0xFFD0FD3E)),
            const SizedBox(height: 20),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
              ),
              child: Column(
                children: [
                  _activityRow("Weight Lifting", "45 mins", "Today"),
                  const Divider(),
                  _activityRow("Swimming", "30 mins", "Yesterday"),
                  const Divider(),
                  _activityRow("Cycling", "60 mins", "2 days ago"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroup(int x, double y) {
    return BarChartGroupData(x: x, barRods: [
      BarChartRodData(toY: y, color: const Color(0xFFD0FD3E), width: 16, borderRadius: BorderRadius.circular(4))
    ]);
  }

  Widget _statCard(String title, String val, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FaIcon(icon, color: color, size: 20),
            const SizedBox(height: 10),
            Text(val, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(title, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _statCardLong(String title, String val, IconData icon, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.2), shape: BoxShape.circle),
            child: FaIcon(icon, color: Colors.black, size: 18),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(val, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
              Text(title, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _activityRow(String title, String time, String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
              Text(time, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
            ],
          ),
          Text(date, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: LEADERBOARD (Rankings & Social)
// ---------------------------------------------------------------------------

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<LeaderboardUser> users = [
      LeaderboardUser(name: "John Doe", rank: "4", points: 12450, isUp: true),
      LeaderboardUser(name: "Sarah Smith", rank: "5", points: 11200, isUp: false),
      LeaderboardUser(name: "Alex Brown", rank: "6", points: 10800, isUp: true),
      LeaderboardUser(name: "Mike Ross", rank: "7", points: 9500, isUp: true),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text("Leaderboard", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _podium("Sarah J.", "2", "90", 120),
                _podium("Madison", "1", "100", 160, isWinner: true),
                _podium("David L.", "3", "80", 100),
              ],
            ),
          ).animate().slideY(begin: 0.3),
          const SizedBox(height: 30),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
              ),
              child: ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F8FA),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Text(user.rank, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(width: 15),
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(user.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                              Text("${user.points} pts", style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ),
                        FaIcon(
                          user.isUp ? FontAwesomeIcons.caretUp : FontAwesomeIcons.caretDown,
                          color: user.isUp ? Colors.green : Colors.red,
                          size: 20,
                        )
                      ],
                    ),
                  ).animate().fadeIn(delay: Duration(milliseconds: 150 * index));
                },
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _podium(String name, String rank, String score, double height, {bool isWinner = false}) {
    return Column(
      children: [
        CircleAvatar(
          radius: isWinner ? 35 : 28,
          backgroundColor: isWinner ? const Color(0xFFD0FD3E) : Colors.grey.withValues(alpha: 0.2),
          child: const CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
          ),
        ),
        const SizedBox(height: 10),
        Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 5),
        Container(
          width: 70,
          height: height,
          decoration: BoxDecoration(
            color: isWinner ? const Color(0xFFD0FD3E) : Colors.white,
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
          ),
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(rank, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
              Text("$score pts", style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ],
    );
  }
}