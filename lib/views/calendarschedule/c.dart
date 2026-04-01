import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Styles ---
const Color kOrangeAccent = Color(0xFFFF9F5A);
const Color kLightPeach = Color(0xFFFFF5EF);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kBorderGrey = Color(0xFFEEEEEE);

// Helper to calculate Alpha from Opacity (0.0 - 1.0) -> (0 - 255)

// --- Data Models ---

enum BookingStatus { booknow, booked }

class Session {
  final String trainerName;
  final String trainerImage;
  final String level;
  final double rating;
  final String category;
  final int durationMin;
  final BookingStatus status;
  final String description;

  Session({
    required this.trainerName,
    required this.trainerImage,
    required this.level,
    required this.rating,
    required this.category,
    required this.durationMin,
    required this.status,
    this.description = "This session focuses on core stability, flexibility, and breathing techniques. Suitable for those looking to improve posture and overall body strength.",
  });
}

class TimeSlot {
  final String time;
  final String dateIndicator;
  final List<Session> sessions;

  TimeSlot({
    required this.time,
    this.dateIndicator = "",
    required this.sessions,
  });
}

// Dummy Data
final List<TimeSlot> scheduleData = [
  TimeSlot(
    time: "08:00",
    dateIndicator: "01.12.2023",
    sessions: [
      Session(
        trainerName: "Mila Rogerson",
        trainerImage: "https://randomuser.me/api/portraits/women/44.jpg",
        level: "Beginners",
        rating: 5.0,
        category: "Pilates",
        durationMin: 50,
        status: BookingStatus.booknow,
      ),
      Session(
        trainerName: "Alex Elderman",
        trainerImage: "https://randomuser.me/api/portraits/men/32.jpg",
        level: "Intermediate",
        rating: 4.4,
        category: "Crossfit",
        durationMin: 60,
        status: BookingStatus.booknow,
      ),
    ],
  ),
  TimeSlot(
    time: "09:00",
    sessions: [
      Session(
        trainerName: "Cristi Brown",
        trainerImage: "https://randomuser.me/api/portraits/women/65.jpg",
        level: "Advanced",
        rating: 4.8,
        category: "Yoga",
        durationMin: 45,
        status: BookingStatus.booked,
      ),
    ],
  ),
];

// ---------------------------------------------------------------------------
// SCREEN 1: CALENDAR SCHEDULE (Existing with Navigation Added)
// ---------------------------------------------------------------------------

class CalendarScheduleScreen extends StatefulWidget {
  const CalendarScheduleScreen({super.key});

  @override
  State<CalendarScheduleScreen> createState() => _CalendarScheduleScreenState();
}

class _CalendarScheduleScreenState extends State<CalendarScheduleScreen> {
  int _selectedTab = 0;
  int _selectedDayIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        leading: const BackButton(),
        title: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            "Calendar",
            style: GoogleFonts.poppins(
              color: kTextBlack,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fade().slideX(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const FaIcon(FontAwesomeIcons.calendar, color: kOrangeAccent),
              onPressed: () {},
            ),
          ).animate().fade().scale(),
        ],
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: kBorderGrey),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                _buildTabItem("Week", 0),
                _buildTabItem("Month", 1),
                _buildTabItem("Year", 2),
              ],
            ),
          ).animate().fade().slideY(begin: -0.2),

          SizedBox(
            height: 100,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(7, (index) => _buildDayItem(index)),
            ),
          ).animate().fade(delay: 100.ms).slideY(begin: -0.1),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: scheduleData.length,
              itemBuilder: (context, index) {
                return _buildTimeSlotGroup(scheduleData[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: isSelected ? kOrangeAccent : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: isSelected ? Colors.white : kTextBlack,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDayItem(int index) {
    final days = ["Mo", "Tu", "We", "Th", "Fr", "Sa", "Su"];
    final dateNum = index + 1;
    final isSelected = _selectedDayIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedDayIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            days[index],
            style: GoogleFonts.poppins(
              color: isSelected ? kOrangeAccent : kTextGrey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? kOrangeAccent : Colors.transparent,
              border: isSelected ? null : Border.all(color: Colors.grey.withValues(alpha: 0.3), width: 2),
            ),
            alignment: Alignment.center,
            child: isSelected
                ? const Icon(Icons.check, color: Colors.white, size: 20)
                : null,
          ),
          const SizedBox(height: 8),
          Text(
            "$dateNum",
            style: GoogleFonts.poppins(
              color: isSelected ? kOrangeAccent : kTextGrey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSlotGroup(TimeSlot slot, int groupIndex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: const BoxDecoration(color: kLightPeach),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                slot.time,
                style: GoogleFonts.poppins(
                  color: kTextBlack,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (slot.dateIndicator.isNotEmpty)
                Text(
                  slot.dateIndicator,
                  style: GoogleFonts.poppins(
                    color: kOrangeAccent,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ).animate().fade(delay: (100 * groupIndex).ms),
        ...slot.sessions.map((session) => _buildSessionCard(session)),
      ],
    );
  }

  Widget _buildSessionCard(Session session) {
    Color badgeColor = kOrangeAccent;
    if (session.level == "Intermediate") badgeColor = const Color(0xFFF4A261);
    if (session.level == "Advanced") badgeColor = const Color(0xFFE76F51);

    final bool isBooked = session.status == BookingStatus.booked;

    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SessionDetailScreen(session: session))),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: kLightPeach.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipOval(
              child: CachedNetworkImage(
                imageUrl: session.trainerImage,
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        session.trainerName,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: kTextBlack,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: badgeColor.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          session.level,
                          style: GoogleFonts.poppins(fontSize: 10, color: badgeColor),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star, size: 14, color: badgeColor),
                      const SizedBox(width: 2),
                      Text(
                        "${session.rating}",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: badgeColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        session.category,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: kTextBlack.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const FaIcon(FontAwesomeIcons.clock, size: 12, color: kOrangeAccent),
                          const SizedBox(width: 4),
                          Text(
                            "${session.durationMin} min",
                            style: GoogleFonts.poppins(fontSize: 12, color: kOrangeAccent),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isBooked ? Colors.grey.shade400 : kOrangeAccent,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          minimumSize: const Size(0, 32),
                        ),
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SessionDetailScreen(session: session))),
                        child: Text(
                          isBooked ? "Booked" : "Book now",
                          style: GoogleFonts.poppins(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().slideX(begin: 0.1, duration: 300.ms).fade(),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: SESSION DETAIL SCREEN
// ---------------------------------------------------------------------------

class SessionDetailScreen extends StatelessWidget {
  final Session session;
  const SessionDetailScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.share, color: kTextBlack), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: CachedNetworkImageProvider(session.category == "Pilates"
                      ? "https://plus.unsplash.com/premium_photo-1663127707574-52a1d22d09c7?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
                      : "https://plus.unsplash.com/premium_photo-1663133850602-256c79e0af99?q=80&w=1472&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 2),
            Text(
              "${session.category} Masterclass",
              style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 200.ms).slideX(),

            const SizedBox(height: 3),
            Row(
              children: [
                _buildChip(session.level, kOrangeAccent),
                const SizedBox(width: 8),
                _buildChip("${session.durationMin} Minutes", kTextBlack),
              ],
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 10),
            Text("Description", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(
              session.description,
              style: GoogleFonts.poppins(color: kTextGrey, fontSize: 14, height: 1.6),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 1),
            _SectionHeader(title: "Your Trainer", onAction: () {}),

            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TrainerProfileScreen(session: session))),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kBorderGrey),
                ),
                child: Row(
                  children: [
                    CircleAvatar(radius: 25, backgroundImage: CachedNetworkImageProvider(session.trainerImage)),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(session.trainerName, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                          Text("Fitness Specialist", style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, size: 16, color: kTextGrey),
                  ],
                ),
              ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
            ),

            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingSuccessScreen(session: session))),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kOrangeAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Text("Confirm Booking", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
              ),
            ).animate().fadeIn(delay: 600.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label, style: GoogleFonts.poppins(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: TRAINER PROFILE SCREEN
// ---------------------------------------------------------------------------

class TrainerProfileScreen extends StatelessWidget {
  final Session session;
  const TrainerProfileScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Trainer Profile", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: kTextBlack)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: kLightPeach,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  CircleAvatar(radius: 60, backgroundImage: CachedNetworkImageProvider(session.trainerImage))
                      .animate().scale(duration: 500.ms, curve: Curves.elasticOut),
                  const SizedBox(height: 16),
                  Text(session.trainerName, style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("${session.category} Master Coach", style: GoogleFonts.poppins(color: kOrangeAccent, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStat("4.9", "Rating"),
                      _buildStat("850+", "Clients"),
                      _buildStat("6 Yrs", "Exp"),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 24),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: kBorderGrey),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Activity Performance", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: [
                          _makeGroupData(0, 12),
                          _makeGroupData(1, 15),
                          _makeGroupData(2, 8),
                          _makeGroupData(3, 18),
                          _makeGroupData(4, 10),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Message Trainer", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String val, String label) {
    return Column(
      children: [
        Text(val, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: GoogleFonts.poppins(color: kTextGrey, fontSize: 12)),
      ],
    );
  }

  BarChartGroupData _makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [BarChartRodData(toY: y, color: kOrangeAccent, width: 18, borderRadius: BorderRadius.circular(4))],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: BOOKING SUCCESS SCREEN
// ---------------------------------------------------------------------------

class BookingSuccessScreen extends StatelessWidget {
  final Session session;
  const BookingSuccessScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 100, color: Colors.green)
                .animate().scale(duration: 600.ms, curve: Curves.bounceOut),
            const SizedBox(height: 24),
            Text(
              "Booking Successful!",
              style: GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold),
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 8),
            Text(
              "Your session with ${session.trainerName} is confirmed.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: kTextGrey),
            ).animate().fadeIn(delay: 400.ms),

            const SizedBox(height: 40),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kLightPeach,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  _SummaryRow(label: "Class", value: session.category),
                  const Divider(height: 32),
                  const _SummaryRow(label: "Date", value: "Dec 01, 2023"),
                  const Divider(height: 32),
                  _SummaryRow(label: "Time", value: "08:00 AM"),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),

            const SizedBox(height: 60),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kTextBlack,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text("Back to Schedule", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// COMMON COMPONENTS
// ---------------------------------------------------------------------------

class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onAction;
  const _SectionHeader({required this.title, required this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          TextButton(onPressed: onAction, child: const Text("View Profile", style: TextStyle(color: kOrangeAccent))),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.poppins(color: kTextGrey, fontSize: 14)),
        Text(value, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}