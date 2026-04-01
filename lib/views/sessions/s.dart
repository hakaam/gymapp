import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

// ---------------------------------------------------------------------------
// ENUMS & MODELS
// ---------------------------------------------------------------------------

enum SessionStatus { pending, completed }

enum TrainerLevel { expert, master, pro }

// ---------------------------------------------------------------------------
// SCREEN 1: SESSIONS OVERVIEW (The Main Hub)
// ---------------------------------------------------------------------------

class SessionsOverviewScreen extends StatelessWidget {
  const SessionsOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color textColor = Colors.black87;
    final Color accentColor = const Color(0xFF6C5CE7);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.black87),
          onPressed: () => Navigator.maybePop(context),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),
        title: Text(
          "Sessions",
          style: GoogleFonts.poppins(color: textColor, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(duration: 400.ms),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ).animate().scale(delay: 200.ms),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9.0), // Uniform screen-level padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: "Live Sessions", showSeeAll: false),
            SizedBox(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 2,
                itemBuilder: (context, index) => LiveSessionCard(
                  accentColor: accentColor,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LiveStreamDetailScreen()),
                  ),
                ).animate().slideX(begin: 0.2, delay: (index * 100).ms),
              ),
            ),
            const SectionHeader(title: "Top Trainers", showSeeAll: true),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                itemBuilder: (context, index) {
                  final trainers = ["Amaka", "Stella", "Derick", "Tayo", "Sean", "Lina"];
                  return TrainerCircle(
                    name: trainers[index],
                    isVerified: index < 2,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TrainerProfileScreen()),
                    ),
                  ).animate().scale(delay: (index * 50).ms + 400.ms);
                },
              ),
            ),
            const SectionHeader(title: "Tutorial Library", showSeeAll: true),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) => VideoCard(
                  imgUrl: "https://plus.unsplash.com/premium_photo-1661513653813-a30f15959c4f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ExercisePlayerScreen()),
                  ),
                ).animate().fadeIn(delay: (index * 100).ms + 600.ms),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: LIVE STREAM DETAIL (Focused Player View)
// ---------------------------------------------------------------------------

class LiveStreamDetailScreen extends StatelessWidget {
  const LiveStreamDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text("Live Stream", style: GoogleFonts.poppins(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: const DecorationImage(
                  image: NetworkImage("https://plus.unsplash.com/premium_photo-1661513653813-a30f15959c4f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withValues(alpha: 0.6)],
                  ),
                ),
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.person, color: Colors.white, size: 16),
                    const SizedBox(width: 8),
                    Text("1.2k Viewers", style: GoogleFonts.poppins(color: Colors.white, fontSize: 12)),
                  ],
                ),
              ),
            ).animate().fadeIn().scale(),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Live Chat", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                    const Divider(),
                    Expanded(
                      child: ListView(
                        children: [
                          _ChatMessage(name: "John", message: "This session is intense! 🔥"),
                          _ChatMessage(name: "Sarah", message: "Loving the form tips."),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().slideY(begin: 0.2),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: TRAINER PROFILE
// ---------------------------------------------------------------------------

class TrainerProfileScreen extends StatelessWidget {
  const TrainerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ).animate().scale(duration: 500.ms),
            const SizedBox(height: 16),
            Text("Derick James", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("Strength & HIIT Specialist", style: GoogleFonts.poppins(color: Colors.grey)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatTile(label: "Experience", value: "8 Yrs"),
                _StatTile(label: "Programs", value: "24"),
                _StatTile(label: "Rating", value: "4.9 ⭐"),
              ],
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 32),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15)],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("About", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
                    const SizedBox(height: 8),
                    Text(
                      "Derick is a certified expert trainer with a focus on high-performance conditioning and functional strength training.",
                      style: GoogleFonts.poppins(color: Colors.grey[700], height: 1.5),
                    ),
                  ],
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
// SCREEN 4: EXERCISE PLAYER
// ---------------------------------------------------------------------------

class ExercisePlayerScreen extends StatelessWidget {
  const ExercisePlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent, title: const Text("Tutorial")),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: const DecorationImage(
                  image: NetworkImage("https://images.unsplash.com/photo-1599447421416-3414500d18a5?w=800&q=80"),
                  fit: BoxFit.cover,
                ),
              ),
              child: const Center(
                child: Icon(Icons.play_circle_fill, color: Colors.white, size: 70),
              ),
            ).animate().fadeIn().scale(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Morning Core Routine", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("15 Minutes • Beginner Friendly", style: GoogleFonts.poppins(color: Colors.grey[600])),
                  const SizedBox(height: 24),
                  Text("Next Up", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F0F5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        const FaIcon(FontAwesomeIcons.personRunning, size: 18),
                        const SizedBox(width: 16),
                        Text("Jumping Jacks - 3 Sets", style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ).animate().slideX(begin: 0.1, delay: 400.ms),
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
// REUSABLE COMPONENTS
// ---------------------------------------------------------------------------

class SectionHeader extends StatelessWidget {
  final String title;
  final bool showSeeAll;

  const SectionHeader({super.key, required this.title, this.showSeeAll = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(7, 6, 7, 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          if (showSeeAll)
            Text("See all", style: GoogleFonts.poppins(color: Colors.grey[500], fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class LiveSessionCard extends StatelessWidget {
  final Color accentColor;
  final VoidCallback onTap;

  const LiveSessionCard({super.key, required this.accentColor, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        width: 300,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15, offset: const Offset(0, 5))],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network("https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D", fit: BoxFit.cover),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(8)),
                        child: const Text("LIVE", style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const CircleAvatar(radius: 12, backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg")),
                const SizedBox(width: 8),
                Text("James Derick", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600)),
                const Spacer(),
                const Icon(Icons.volume_up, size: 16, color: Colors.grey),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TrainerCircle extends StatelessWidget {
  final String name;
  final bool isVerified;
  final VoidCallback onTap;

  const TrainerCircle({super.key, required this.name, required this.isVerified, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.withValues(alpha: 0.3))),
                  child: const CircleAvatar(radius: 30, backgroundImage: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg")),
                ),
                if (isVerified)
                  const CircleAvatar(radius: 10, backgroundColor: Colors.white, child: Icon(Icons.verified, color: Colors.blue, size: 14)),
              ],
            ),
            const SizedBox(height: 8),
            Text(name, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class VideoCard extends StatelessWidget {
  final String imgUrl;
  final VoidCallback onTap;

  const VideoCard({super.key, required this.imgUrl, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(imgUrl, fit: BoxFit.cover),
              Center(child: Icon(Icons.play_circle_fill, color: Colors.white.withValues(alpha: 0.8), size: 36)),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _ChatMessage extends StatelessWidget {
  final String name;
  final String message;

  const _ChatMessage({required this.name, required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.poppins(color: Colors.black87, fontSize: 13),
          children: [
            TextSpan(text: "$name: ", style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: message),
          ],
        ),
      ),
    );
  }
}