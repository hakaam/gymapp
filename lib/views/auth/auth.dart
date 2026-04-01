import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// Ensure this path is correct for your Home page
import '../home/h.dart';

// =============================================================================
// UNIFIED THEME CONSTANTS (Gym Fitness Light Theme)
// =============================================================================
const Color kPrimary = Color(0xFF1A1A1A);    // Pure Black for Buttons
const Color kAccent = Color(0xFF2563EB);     // Royal Blue for Energy
const Color kBackground = Color(0xFFF8FAFC); // Slate 50 (Clean Background)
const Color kSurface = Color(0xFFFFFFFF);    // White (Cards)
const Color kField = Color(0xFFF1F5F9);      // Slate 100 (Inputs)
const Color kDark = Color(0xFF0F172A);       // Slate 900 (Bold Text)
const Color kSubtle = Color(0xFF64748B);     // Slate 500 (Subtext)

// =============================================================================
// REUSABLE MODERN COMPONENTS
// =============================================================================

class AppCard extends StatelessWidget {
  final Widget child;
  const AppCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.black.withValues(alpha: 0.04)),
        boxShadow: [
          BoxShadow(
            color: kDark.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }
}

class ModernTextField extends StatelessWidget {
  final String hint;
  final IconData icon;
  final bool obscure;

  const ModernTextField({
    super.key,
    required this.hint,
    required this.icon,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kField,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        obscureText: obscure,
        style: GoogleFonts.plusJakartaSans(color: kDark, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.plusJakartaSans(color: kSubtle, fontSize: 14),
          prefixIcon: Icon(icon, size: 18, color: kAccent),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(20),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const PrimaryButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 64,
        decoration: BoxDecoration(
          color: kPrimary,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: kPrimary.withValues(alpha: 0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.bebasNeue(
              color: Colors.white,
              fontSize: 22,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ).animate().scale(delay: 100.ms, curve: Curves.easeOutBack),
    );
  }
}

// =============================================================================
// SCREEN 1: LOGIN SCREEN
// =============================================================================

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: const BackButton(color: kDark)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const FaIcon(FontAwesomeIcons.dumbbell, color: kAccent, size: 42)
                .animate().scale(duration: 600.ms),
            const SizedBox(height: 24),
            Text(
              "Welcome Back",
              style: GoogleFonts.bebasNeue(fontSize: 48, color: kDark, letterSpacing: 1.5),
            ).animate().fadeIn().slideX(begin: -0.2),
            Text(
              "Sign in to track your workout progress.",
              style: GoogleFonts.plusJakartaSans(color: kSubtle, fontSize: 16),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 32),
            AppCard(
              child: Column(
                children: [
                  const ModernTextField(hint: "Email Address", icon: FontAwesomeIcons.envelope),
                  const SizedBox(height: 16),
                  const ModernTextField(hint: "Password", icon: FontAwesomeIcons.lock, obscure: true),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen())),
                      child: Text("Forgot Password?", style: GoogleFonts.plusJakartaSans(color: kAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(
                    label: "SIGN IN",
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage())),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, duration: 600.ms),
            const SizedBox(height: 30),
            Center(
              child: TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen())),
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.plusJakartaSans(color: kSubtle),
                    children: [
                      const TextSpan(text: "New Athlete? "),
                      TextSpan(text: "Create Account", style: GoogleFonts.plusJakartaSans(color: kAccent, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SCREEN 2: SIGNUP SCREEN
// =============================================================================

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: const BackButton(color: kDark)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "Join the Club",
              style: GoogleFonts.bebasNeue(fontSize: 48, color: kDark, letterSpacing: 1.5),
            ).animate().fadeIn().slideX(begin: -0.2),
            Text(
              "Start your transformation journey today.",
              style: GoogleFonts.plusJakartaSans(color: kSubtle, fontSize: 16),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 32),
            AppCard(
              child: Column(
                children: [
                  const ModernTextField(hint: "Full Name", icon: FontAwesomeIcons.user),
                  const SizedBox(height: 16),
                  const ModernTextField(hint: "Email Address", icon: FontAwesomeIcons.envelope),
                  const SizedBox(height: 16),
                  const ModernTextField(hint: "Password", icon: FontAwesomeIcons.lock, obscure: true),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: "CREATE ACCOUNT",
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, duration: 600.ms),
            const SizedBox(height: 30),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.plusJakartaSans(color: kSubtle),
                    children: [
                      const TextSpan(text: "Member already? "),
                      TextSpan(text: "Sign In", style: GoogleFonts.plusJakartaSans(color: kAccent, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// SCREEN 3: FORGOT PASSWORD SCREEN
// =============================================================================

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: const BackButton(color: kDark)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "Recover Account",
              style: GoogleFonts.bebasNeue(fontSize: 48, color: kDark, letterSpacing: 1.5),
            ).animate().fadeIn().slideX(begin: -0.2),
            Text(
              "Enter your email to receive reset instructions.",
              style: GoogleFonts.plusJakartaSans(color: kSubtle, fontSize: 16),
            ).animate().fadeIn(delay: 200.ms),
            const SizedBox(height: 40),
            AppCard(
              child: Column(
                children: [
                  const ModernTextField(hint: "Email Address", icon: FontAwesomeIcons.envelope),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: "SEND RESET LINK",
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, duration: 600.ms),
          ],
        ),
      ),
    );
  }
}