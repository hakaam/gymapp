import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';

import '../auth/auth.dart'; // Ensure this path is correct in your project

// --- Global Theme Constants (Light Gym Theme) ---
const Color kBackground = Color(0xFFF8FAFC); // Slate 50 (Off-white)
const Color kSurface = Color(0xFFFFFFFF); // Pure White
const Color kPrimary = Color(0xFF2563EB); // Royal Blue (Energy & Trust)
const Color kSecondary = Color(0xFF06B6D4); // Cyan (Freshness)
const Color kAccent = Color(0xFFF59E0B); // Amber (Highlights)
const Color kTextPrimary = Color(0xFF0F172A); // Slate 900 (Very Dark Blue/Black)
const Color kTextSecondary = Color(0xFF64748B); // Slate 500 (Grey)

// --- Shared Components ---

class ModernCard extends StatelessWidget {
  final Widget child;
  final double? height;
  final Color? color;
  final Gradient? gradient;
  final Border? border;

  const ModernCard({
    super.key,
    required this.child,
    this.height,
    this.color,
    this.gradient,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color ?? kSurface,
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        // Subtle grey border for separation on light background
        border: border ?? Border.all(color: Colors.grey.withValues(alpha: 0.1), width: 1),
        boxShadow: [
          BoxShadow(
            // Soft grey shadow for depth
            color: Color(0xFF64748B).withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }
}

// --- Screen 0: Splash Screen ---

class GymSplash extends StatefulWidget {
  const GymSplash({super.key});

  @override
  State<GymSplash> createState() => _GymSplashState();
}

class _GymSplashState extends State<GymSplash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 3500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground, // Light Background
      body: Stack(
        children: [
          // Background Aesthetic Blob (Top Right)
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kPrimary.withValues(alpha: 0.05), // Very subtle tint
              ),
            ),
          ),

          // Background Aesthetic Blob (Bottom Left)
          Positioned(
            bottom: -80,
            left: -40,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kSecondary.withValues(alpha: 0.05),
              ),
            ),
          ),

          // Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Modern Logo Container
                Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [kPrimary, kSecondary],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: kPrimary.withValues(alpha: 0.3), // Colored shadow
                        blurRadius: 30,
                        offset: const Offset(0, 15),
                      ),
                    ],
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.personRunning, // Changed to Runner icon
                    color: Colors.white,
                    size: 64,
                  ),
                )
                    .animate()
                    .scale(duration: 800.ms, curve: Curves.elasticOut)
                    .then(delay: 200.ms)
                    .shimmer(duration: 1200.ms, color: Colors.white.withValues(alpha: 0.4)),

                const SizedBox(height: 40),

                // Title
                Text(
                  "FIT TRACKER",
                  style: GoogleFonts.bebasNeue( // Strong, Bold Condensed Font
                    color: kTextPrimary, // Dark Text
                    fontSize: 52,
                    letterSpacing: 2.0,
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack),

                const SizedBox(height: 8),

                // Subtitle
                Text(
                  "Every Step Counts.",
                  style: GoogleFonts.plusJakartaSans(
                    color: kTextSecondary, // Grey Text
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 60),

                // Loading Indicator
                SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    color: kPrimary,
                    strokeWidth: 3,
                    backgroundColor: kPrimary.withValues(alpha: 0.1),
                  ),
                ).animate().fadeIn(delay: 1000.ms),
              ],
            ),
          ),

          // Footer
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "VERSION 1.0",
                style: GoogleFonts.bebasNeue(
                  color: kTextSecondary.withValues(alpha: 0.4),
                  fontSize: 14,
                  letterSpacing: 1.5,
                ),
              ),
            ).animate().fadeIn(delay: 1200.ms),
          ),
        ],
      ),
    );
  }
}