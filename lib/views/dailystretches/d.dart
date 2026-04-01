import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// ---------------------------------------------------------------------------
// MODELS & ENUMS
// ---------------------------------------------------------------------------

enum StretchCategory { beginner, intermediate, advanced }

class StretchPose {
  final String title;
  final String duration;
  final String imageUrl;
  final Color startColor;
  final Color endColor;
  final StretchCategory category;
  final String description;

  StretchPose({
    required this.title,
    required this.duration,
    required this.imageUrl,
    required this.startColor,
    required this.endColor,
    required this.category,
    required this.description,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: DAILY STRETCHES (List)
// ---------------------------------------------------------------------------

class DailyStretchesScreen extends StatelessWidget {
  const DailyStretchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<StretchPose> poses = [
      StretchPose(
        title: "Cat Cow Pose",
        duration: "5 min",
        imageUrl: "https://media1.popsugar-assets.com/files/thumbor/FcTiEzA4dpzP5LND0I0csu36jQE=/1456x1456/filters:format_auto():quality(85):extract_cover()/2025/01/10/960/n/1922729/tmp_TSf6dQ_46ee51111cabbf45_PS24_Fitness_CatCow_Horizontal.jpg",
        startColor: Colors.white,
        endColor: const Color(0xFFFFEBF2),
        category: StretchCategory.beginner,
        description: "Gently warms up the spine and relieves tension in the back and neck.",
      ),
      StretchPose(
        title: "Low Lunge",
        duration: "3 min",
        imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQDpXiYSn2dATWJ__ueTc-fMtg7TgKGQ62rw&s",
        startColor: Colors.white,
        endColor: const Color(0xFFFFF9E6),
        category: StretchCategory.beginner,
        description: "Stretches the hips, quads, and glutes while strengthening the knees.",
      ),
      StretchPose(
        title: "Spinal Twist",
        duration: "4 min",
        imageUrl: "https://www.yogaclassplan.com/wp-content/uploads/2021/06/5-reclining-spinal-twist.jpg",
        startColor: Colors.white,
        endColor: const Color(0xFFE8F9F1),
        category: StretchCategory.intermediate,
        description: "Increases spinal mobility and aids digestion by massaging internal organs.",
      ),
      StretchPose(
        title: "Triangle Pose",
        duration: "5 min",
        imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTE-xyBLSqJVH_TDBDTZwuFGAswiU37DltrLg&s",
        startColor: Colors.white,
        endColor: const Color(0xFFF3EFFF),
        category: StretchCategory.intermediate,
        description: "Strengthens legs and stretches the hips, groins, hamstrings, and calves.",
      ),
      StretchPose(
        title: "Cobra Stretch",
        duration: "2 min",
        imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrbTKHXNZTGcKM6oXGX89t9ZtWL8wtUtTIUA&s",
        startColor: Colors.white,
        endColor: const Color(0xFFE0F7FA),
        category: StretchCategory.advanced,
        description: "Opens the chest and strengthens the spine, shoulders, and abdomen.",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          "Daily Stretches",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2E3A59),
          ),
        ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: const NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
              backgroundColor: Colors.grey.shade200,
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: poses.length,
        itemBuilder: (context, index) {
          return StretchCardWidget(
            pose: poses[index],
            index: index,
          );
        },
      ),
    );
  }
}

class StretchCardWidget extends StatelessWidget {
  final StretchPose pose;
  final int index;

  const StretchCardWidget({
    super.key,
    required this.pose,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => StretchDetailScreen(pose: pose)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              // Background Gradient
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [pose.startColor, pose.endColor],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(16), // Padding > 9
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              pose.category.name.toUpperCase(),
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                                color: Colors.black54,
                              ),
                            ),
                          ).animate().fadeIn(delay: (400 + (index * 100)).ms),
                          const SizedBox(height: 8),
                          Text(
                            pose.title,
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E272E),
                            ),
                          ).animate().fadeIn(delay: (200 + (index * 100)).ms).slideX(begin: -0.1),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.access_time, size: 14, color: Colors.black45),
                              const SizedBox(width: 4),
                              Text(
                                pose.duration,
                                style: GoogleFonts.poppins(fontSize: 12, color: Colors.black45),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Hero(
                        tag: "pose_${pose.title}",
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: Image.network(
                            pose.imageUrl,
                            fit: BoxFit.contain,
                            height: 100,
                            errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.fitness_center, color: Colors.grey, size: 50),
                          ).animate()
                              .scale(delay: (300 + (index * 150)).ms, duration: 500.ms, curve: Curves.easeOutBack),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ).animate().fadeIn(delay: (index * 100).ms, duration: 500.ms).slideY(begin: 0.1),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: STRETCH DETAILS
// ---------------------------------------------------------------------------

class StretchDetailScreen extends StatelessWidget {
  final StretchPose pose;

  const StretchDetailScreen({super.key, required this.pose});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Illustration Area
          Expanded(
            flex: 4,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [pose.endColor, Colors.white],
                  center: Alignment.center,
                  radius: 0.8,
                ),
              ),
              child: Center(
                child: Hero(
                  tag: "pose_${pose.title}",
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      pose.imageUrl,
                      height: 250,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
            ),
          ),

          // Details Sheet
          Expanded(
            flex: 6,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24), // Main content padding > 14
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 30,
                    offset: const Offset(0, -10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pose.title,
                            style: GoogleFonts.poppins(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF2E3A59),
                            ),
                          ),
                          Text(
                            "${pose.category.name.toUpperCase()} • ${pose.duration}",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: pose.endColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.play_arrow, color: Colors.black.withValues(alpha: 0.7)),
                      ),
                    ],
                  ).animate().fadeIn().slideY(begin: 0.2),

                  const SizedBox(height: 24),
                  Text(
                    "Description",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2E3A59),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pose.description,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.6,
                    ),
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 24),
                  Text(
                    "Benefits",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2E3A59),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildBenefitChip(Icons.fitness_center, "Flexibility"),
                      _buildBenefitChip(Icons.accessibility_new, "Posture"),
                      _buildBenefitChip(Icons.self_improvement, "Relaxing"),
                    ],
                  ).animate().fadeIn(delay: 300.ms).slideX(),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const StretchCompletionScreen()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E3A59),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        "Start Session",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ).animate().scale(delay: 400.ms),
                ],
              ),
            ).animate().slideY(begin: 0.3, duration: 500.ms, curve: Curves.easeOutQuart),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F6FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF2E3A59)),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF2E3A59),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: COMPLETION / SUMMARY
// ---------------------------------------------------------------------------

class StretchCompletionScreen extends StatelessWidget {
  const StretchCompletionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F9F1),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withValues(alpha: 0.1),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: const Center(
                child: Icon(FontAwesomeIcons.check, size: 80, color: Color(0xFF2ECC71)),
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

            const SizedBox(height: 40),

            Text(
              "Session Completed!",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2E3A59),
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),

            const SizedBox(height: 12),

            Text(
              "You've successfully completed your daily stretch routine. Keep up the good work!",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey,
                height: 1.5,
              ),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 40),

            // Stats Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatColumn("15", "Minutes", Icons.timer),
                Container(height: 40, width: 1, color: Colors.grey[300]),
                _buildStatColumn("120", "Calories", Icons.local_fire_department),
                Container(height: 40, width: 1, color: Colors.grey[300]),
                _buildStatColumn("5", "Poses", Icons.accessibility),
              ],
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),

            const Spacer(),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E3A59),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  "Done",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 600.ms),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF2E3A59), size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2E3A59),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}