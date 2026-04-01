import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';

// --- Constants & Styles ---
// Using specific colors from the design
const Color kLimeGreen = Color(0xFFDFFF4F);
const Color kPurpleAccent = Color(0xFF9D8BFF); // The purple background in detail
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kTextWhite = Colors.white;

// Helper to calculate Alpha from Opacity (0.0 - 1.0) -> (0 - 255)

// Data Model
class Article {
  final String title;
  final String description;
  final String imageUrl;
  final String date;

  Article({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.date,
  });
}

// Dummy Data
final List<Article> articlesData = [
  Article(
    title: "Strength Training Tips",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
    imageUrl: "https://plus.unsplash.com/premium_photo-1664298336349-5f509828df83?q=80&w=688&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    date: "September 15",
  ),
  Article(
    title: "Healthy Weight Loss",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
    imageUrl: "https://plus.unsplash.com/premium_photo-1664910764486-bed06a30a71b?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1yZWxhdGVkfDN8fHxlbnwwfHx8fHw%3D",
    date: "September 18",
  ),
  Article(
    title: "Unlock Your Gym Potential",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
    imageUrl: "https://plus.unsplash.com/premium_photo-1661929127291-4c4b25724d99?q=80&w=686&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    date: "September 20",
  ),
  Article(
    title: "From Beginner To Buff",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
    imageUrl: "https://plus.unsplash.com/premium_photo-1661373643255-b1d6e0767bfe?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    date: "September 22",
  ),
  Article(
    title: "Strategies For Gym Success",
    description: "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
    imageUrl: "https://plus.unsplash.com/premium_photo-1664297639323-869f9df952a6?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    date: "September 25",
  ),
];

// --- Screen 1: Articles List (10 - A) ---

class ArticlesListScreen extends StatefulWidget {
  const ArticlesListScreen({super.key});

  @override
  State<ArticlesListScreen> createState() => _ArticlesListScreenState();
}

class _ArticlesListScreenState extends State<ArticlesListScreen> {
  // Navigation helper
  void _navigateToDetail(Article article) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ArticleDetailScreen(article: article),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold background is handled by main.dart theme as requested
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Custom leading
        backgroundColor: Colors.transparent, // As requested
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.chevronLeft, color: kTextBlack, size: 18),
                onPressed: () => Navigator.of(context).maybePop(),
              ).animate().fade().scale(),
              Text(
                "Resources",
                style: GoogleFonts.poppins(
                  color: kPurpleAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fade().slideX(begin: -0.2),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.magnifyingGlass, color: kPurpleAccent, size: 20),
            onPressed: () {},
          ).animate().fade(delay: 100.ms),
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.bell, color: kPurpleAccent, size: 20),
            onPressed: () {},
          ).animate().fade(delay: 200.ms),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: const NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ),
          ).animate().fade(delay: 300.ms).scale(),
        ],
      ),
      body: Column(
        children: [
          // Filter Buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 14, 2),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(right: 7),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: kPurpleAccent,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                          side: const BorderSide(color: Colors.white),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Workout Videos",
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ).animate().fade().slideY(begin: 0.2),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 7),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kLimeGreen,
                        foregroundColor: kTextBlack,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () {},
                      child: Text(
                        "Articles & Tips",
                        style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ).animate().fade().slideY(begin: 0.2, delay: 100.ms),
                ),
              ],
            ),
          ),

          // List Items
          Expanded(
            child: ListView.builder(
              itemCount: articlesData.length,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              itemBuilder: (context, index) {
                final article = articlesData[index];
                return GestureDetector(
                  onTap: () => _navigateToDetail(article),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: kCardWhite,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Text Section
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8.0, top: 4, left: 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  article.title,
                                  style: GoogleFonts.poppins(
                                    color: kTextBlack,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  article.description,
                                  style: GoogleFonts.poppins(
                                    color: kTextGrey,
                                    fontSize: 12,
                                  ),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Image Section
                        Expanded(
                          flex: 2,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: CachedNetworkImage(
                                  imageUrl: article.imageUrl,
                                  height: 100,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorWidget: (context, url, error) => const Icon(Icons.error),
                                ),
                              ),
                              const Positioned(
                                top: 8,
                                right: 8,
                                child: FaIcon(
                                  FontAwesomeIcons.solidStar,
                                  color: kLimeGreen,
                                  size: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate()
                      .fade(duration: 400.ms, delay: (100 * index).ms)
                      .slideY(begin: 0.2, curve: Curves.easeOut),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// --- Screen 2: Article Detail (10 - B) ---

class ArticleDetailScreen extends StatelessWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            children: [
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.chevronLeft, color: kTextBlack, size: 18),
                onPressed: () => Navigator.pop(context),
              ).animate().fade().scale(),
              Text(
                "Resources",
                style: GoogleFonts.poppins(
                  color: kPurpleAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fade().slideX(begin: -0.2),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.magnifyingGlass, color: kPurpleAccent, size: 20),
            onPressed: () {},
          ).animate().fade(delay: 100.ms),
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.bell, color: kPurpleAccent, size: 20),
            onPressed: () {},
          ).animate().fade(delay: 200.ms),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: const NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
            ),
          ).animate().fade(delay: 300.ms).scale(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Filter Buttons (Replicated from screen A for consistency)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 7),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: kPurpleAccent,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                            side: const BorderSide(color: Colors.white),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () => Navigator.pop(context), // Go back to videos/list
                        child: Text(
                          "Workout Videos",
                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ).animate().fade().slideY(begin: 0.2),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 7),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kLimeGreen,
                          foregroundColor: kTextBlack,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {},
                        child: Text(
                          "Articles & Tips",
                          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ).animate().fade().slideY(begin: 0.2, delay: 100.ms),
                  ),
                ],
              ),
            ),

            // Header Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      article.title,
                      style: GoogleFonts.poppins(
                        color: kLimeGreen,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const FaIcon(FontAwesomeIcons.solidStar, color: kLimeGreen, size: 20)
                      .animate()
                      .scale(delay: 300.ms),
                ],
              ),
            ).animate().fade().slideX(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: kPurpleAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Published On ${article.date}",
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms),

            const SizedBox(height: 16),

            // Main Image Container with Purple Background
            Container(
              width: double.infinity,
              color: kPurpleAccent,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: CachedNetworkImage(
                    imageUrl: article.imageUrl,
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                ).animate().fade().scale(curve: Curves.easeOutBack),
              ),
            ).animate().fade().slideY(begin: 0.1),

            // Content Text
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Discover essential ${article.title} to maximize your workouts and achieve your fitness goals efficiently. Learn how to optimize your routine, prevent injuries, and unlock your full potential in the gym.",
                    style: GoogleFonts.poppins(
                      color: Colors.black87.withValues(alpha: 0.9),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ).animate().fade(delay: 400.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Plan Your Routine:",
                    style: GoogleFonts.poppins(
                      color: kPurpleAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fade(delay: 500.ms).slideX(),
                  const SizedBox(height: 8),
                  Text(
                    "Before starting any workout, plan your routine for the week. Focus on different muscle groups on different days to allow for adequate rest and recovery.",
                    style: GoogleFonts.poppins(
                      color: Colors.black87.withValues(alpha: 0.9),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ).animate().fade(delay: 550.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Warm-Up:",
                    style: GoogleFonts.poppins(
                      color: kPurpleAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fade(delay: 600.ms).slideX(),
                  const SizedBox(height: 8),
                  Text(
                    "Begin your workout with a proper warm-up session. This could include light cardio exercises like jogging or jumping jacks, as well as dynamic stretches to prepare your muscles for the upcoming workout.",
                    style: GoogleFonts.poppins(
                      color: Colors.black87.withValues(alpha: 0.9),
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ).animate().fade(delay: 650.ms),

                  // Bottom margin spacing
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}