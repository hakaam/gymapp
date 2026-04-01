import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// ---------------------------------------------------------------------------
// SCREEN 1: ALL TRAINERS SCHEDULE
// ---------------------------------------------------------------------------

class AllTrainersScreenmjhess extends StatefulWidget {
  const AllTrainersScreenmjhess({super.key});

  @override
  State<AllTrainersScreenmjhess> createState() => _AllTrainersScreenmjhessState();
}

class _AllTrainersScreenmjhessState extends State<AllTrainersScreenmjhess> {
  int _selectedDateIndex = 4; // Selects 'S 15' (Saturday)

  final List<Map<String, String>> _dates = [
    {'day': '11', 'week': 'W'},
    {'day': '12', 'week': 'T'},
    {'day': '13', 'week': 'F'},
    {'day': '14', 'week': 'S'},
    {'day': '15', 'week': 'S'},
    {'day': '16', 'week': 'M'},
    {'day': '17', 'week': 'T'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(180),
        child: Container(
          padding: const EdgeInsets.only(top: 50, left: 14, right: 14, bottom: 16),
          decoration: const BoxDecoration(
            color: Color(0xFF6B5DD3), // Theme Purple
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: Column(
            children: [
              // Top Bar
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Container(
                      height: 45,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "All Trainers",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                    ),
                    child: const Icon(Icons.calendar_month_outlined, color: Colors.white, size: 20),
                  ),
                ],
              ).animate().fadeIn().slideX(),

              const SizedBox(height: 24),

              // Date Strip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_dates.length, (index) {
                  bool isSelected = _selectedDateIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedDateIndex = index),
                    child: Column(
                      children: [
                        Text(
                          _dates[index]['week']!,
                          style: GoogleFonts.poppins(
                            color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.5),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.transparent,
                            shape: BoxShape.circle,
                            border: isSelected ? null : Border.all(color: Colors.white.withValues(alpha: 0.2)),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _dates[index]['day']!,
                            style: GoogleFonts.poppins(
                              color: isSelected ? const Color(0xFF6B5DD3) : Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ).animate(target: isSelected ? 1 : 0).scale(duration: 200.ms),
                      ],
                    ),
                  ).animate().slideY(delay: (index * 30).ms, begin: 0.5);
                }),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTimeSection("07:00"),
              TrainerScheduleCard(
                name: "Daniel Smith",
                details: "60 min · Gym · Stretching · Swimming",
                imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
                onTap: () => _navToBooking(context, "Daniel Smith", "https://randomuser.me/api/portraits/men/32.jpg"),
              ),
              TrainerScheduleCard(
                name: "Samantha Lee",
                details: "60 min · Gym · Stretching · TRX",
                imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
                onTap: () => _navToBooking(context, "Samantha Lee", "https://randomuser.me/api/portraits/women/44.jpg"),
                delay: 100,
              ),

              _buildTimeSection("08:00"),
              TrainerScheduleCard(
                name: "Victor Sambursky",
                details: "60 min · Yoga · Stretching · Swimming",
                imageUrl: "https://randomuser.me/api/portraits/men/86.jpg",
                onTap: () => _navToBooking(context, "Victor Sambursky", "https://randomuser.me/api/portraits/men/86.jpg"),
                delay: 200,
              ),

              const SizedBox(height: 2),

              // Conflict Section
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.redAccent.withValues(alpha: 0.2)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.redAccent, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      "09:00 — You already have plans",
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.redAccent, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 8),

              // Faded Items with Striped Background
              Stack(
                children: [
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 7.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: CustomPaint(painter: StripedPainter()),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      TrainerScheduleCard(
                        name: "Daniel Smith",
                        details: "60 min · Gym · Yoga · Swimming",
                        imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
                        isFaded: true,
                        onTap: () {},
                      ),
                      TrainerScheduleCard(
                        name: "Samantha Lee",
                        details: "60 min · Gym · Stretching · TRX",
                        imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
                        isFaded: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),

              _buildTimeSection("10:00"),
              TrainerScheduleCard(
                name: "Victor Sambursky",
                details: "60 min · Yoga · Stretching · Swimming",
                imageUrl: "https://randomuser.me/api/portraits/men/86.jpg",
                onTap: () => _navToBooking(context, "Victor Sambursky", "https://randomuser.me/api/portraits/men/86.jpg"),
                delay: 300,
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  void _navToBooking(BuildContext context, String name, String img) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TrainerBookingScreen(trainerName: name, imageUrl: img),
      ),
    );
  }

  Widget _buildTimeSection(String time) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8, left: 10),
      child: Text(
        time,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: TRAINER BOOKING / PROFILE
// ---------------------------------------------------------------------------

class TrainerBookingScreen extends StatefulWidget {
  final String trainerName;
  final String imageUrl;

  const TrainerBookingScreen({
    super.key,
    required this.trainerName,
    required this.imageUrl,
  });

  @override
  State<TrainerBookingScreen> createState() => _TrainerBookingScreenState();
}

class _TrainerBookingScreenState extends State<TrainerBookingScreen> {
  int _friendCount = 1;

  @override
  Widget build(BuildContext context) {
    // High quality hero image
    const String heroImage = "https://images.unsplash.com/photo-1534438327276-14e5300c3a48?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80";

    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image (Top Half)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.55,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  heroImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey),
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.1),
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 150,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.trainerName,
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ).animate().fadeIn().slideX(),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _buildStatBadge(FontAwesomeIcons.clock, "60 min"),
                          _buildStatBadge(FontAwesomeIcons.dumbbell, "Gym"),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildStatBadge(Icons.compass_calibration, "TRX"),
                          _buildStatBadge(Icons.flash_on, "Stretching"),
                        ],
                      ),
                    ],
                  ).animate().fadeIn(delay: 200.ms),
                ),
              ],
            ),
          ),

          // 2. Custom App Bar
          Positioned(
            top: 50,
            left: 14,
            right: 14,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _circleIconBtn(Icons.close, () => Navigator.pop(context)),
                Text(
                  "SuperFit",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    _circleIconBtn(Icons.ios_share, () {}),
                    const SizedBox(width: 8),
                    _circleIconBtn(Icons.star_border, () {}),
                  ],
                ),
              ],
            ),
          ),

          // 3. Bottom White Content
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.5,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 110),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 7.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Activities with ${widget.trainerName.split(' ')[0]}",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      _buildActivityCard(
                        type: "Class",
                        title: "TRX Training",
                        imageUrl: "https://images.unsplash.com/photo-1599058945522-28d584b6f0ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=150&q=80",
                        delay: 100,
                      ),
                      _buildActivityCard(
                        type: "Class",
                        title: "Stretching",
                        imageUrl: "https://images.unsplash.com/photo-1594381898411-846e7d193883?ixlib=rb-4.0.3&auto=format&fit=crop&w=150&q=80",
                        delay: 200,
                      ),
                      _buildActivityCard(
                        type: "Private",
                        title: "Yoga Session",
                        imageUrl: "https://images.unsplash.com/photo-1544367563-121910aa662f?ixlib=rb-4.0.3&auto=format&fit=crop&w=150&q=80",
                        delay: 300,
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 4. Floating Booking Card
          Positioned(
            top: MediaQuery.of(context).size.height * 0.44,
            left: 21,
            right: 21,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Book Personal Training",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Icon(Icons.info_outline, size: 20, color: Colors.grey),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 50,
                            height: 32,
                            child: Stack(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundImage: NetworkImage(widget.imageUrl),
                                ),
                                Positioned(
                                  left: 22,
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey.shade200),
                                    ),
                                    child: const Center(child: Text("+1", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold))),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "Invite friend?",
                            style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[700]),
                          ),
                        ],
                      ),

                      // Counter
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            _counterBtn("-", () {
                              if (_friendCount > 0) setState(() => _friendCount--);
                            }),
                            SizedBox(
                              width: 30,
                              child: Center(child: Text("$_friendCount", style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                            ),
                            _counterBtn("+", () {
                              setState(() => _friendCount++);
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Sunday, 15 Aug",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "08:00 – 09:00",
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Navigate to Checkout Screen
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckoutScreen(
                                trainerName: widget.trainerName,
                                price: "\$63.00",
                                imageUrl: widget.imageUrl,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        ),
                        child: Text(
                          "Book",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ).animate().slideY(begin: 0.2, duration: 600.ms),
          ),
        ],
      ),
    );
  }

  Widget _counterBtn(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  Widget _circleIconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.3),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildStatBadge(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.white.withValues(alpha: 0.7), size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.poppins(color: Colors.white.withValues(alpha: 0.9), fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard({
    required String type,
    required String title,
    required String imageUrl,
    int delay = 0,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          Container(
            padding: const EdgeInsets.all(2), // White border effect
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(imageUrl),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.chevron_right, size: 20),
          ),
        ],
      ),
    ).animate().fadeIn().slideX(delay: delay.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: CHECKOUT SCREEN
// ---------------------------------------------------------------------------

class CheckoutScreen extends StatefulWidget {
  final String trainerName;
  final String price;
  final String imageUrl;

  const CheckoutScreen({
    super.key,
    required this.trainerName,
    required this.price,
    required this.imageUrl,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedCardIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Checkout",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Order Summary Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        widget.imageUrl,
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Personal Training",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            widget.trainerName,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Today, 08:00 - 09:00",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF6B5DD3),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      widget.price,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.only(left: 7.0),
                child: Text(
                  "Payment Method",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Credit Cards List
              _buildCreditCard(0, "MasterCard", "**** **** **** 5928", const Color(0xFF1A1F71)),
              _buildCreditCard(1, "Visa", "**** **** **** 1234", const Color(0xFF192126)),

              const SizedBox(height: 30),

              // Cost Breakdown
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                ),
                child: Column(
                  children: [
                    _buildRowItem("Subtotal", "\$60.00"),
                    const SizedBox(height: 12),
                    _buildRowItem("Tax (5%)", "\$3.00"),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.0),
                      child: Divider(),
                    ),
                    _buildRowItem("Total", "\$63.00", isBold: true),
                  ],
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 40),

              // Pay Button
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 7),
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BookingSuccessScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B5DD3),
                    foregroundColor: Colors.white,
                    elevation: 10,
                    shadowColor: const Color(0xFF6B5DD3).withValues(alpha: 0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Pay Now",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ).animate().slideY(begin: 1.0, delay: 300.ms),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCreditCard(int index, String type, String number, Color color) {
    bool isSelected = _selectedCardIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedCardIndex = index),
      child: AnimatedContainer(
        duration: 300.ms,
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: isSelected ? null : Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                blurRadius: 15,
                offset: const Offset(0, 8),
              )
            else
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
          ],
        ),
        child: Row(
          children: [
            Icon(
              type == "MasterCard" ? FontAwesomeIcons.ccMastercard : FontAwesomeIcons.ccVisa,
              color: isSelected ? Colors.white : Colors.black,
              size: 30,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type,
                    style: GoogleFonts.poppins(
                      color: isSelected ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    number,
                    style: GoogleFonts.poppins(
                      color: isSelected ? Colors.white.withValues(alpha: 0.7) : Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle, color: Colors.white, size: 24)
            else
              Icon(Icons.circle_outlined, color: Colors.grey.withValues(alpha: 0.5), size: 24),
          ],
        ),
      ),
    ).animate().fadeIn().slideX(delay: (index * 100).ms);
  }

  Widget _buildRowItem(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: isBold ? Colors.black : Colors.grey,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            fontSize: isBold ? 18 : 14,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: BOOKING SUCCESS SCREEN
// ---------------------------------------------------------------------------

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: const Color(0xFF6B5DD3).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(Icons.check_rounded, color: Color(0xFF6B5DD3), size: 80),
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

            const SizedBox(height: 32),

            Text(
              "Booking Confirmed!",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                "Your session with Alexander Bell has been successfully scheduled for Sunday, 15 Aug.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
            ).animate().fadeIn(delay: 400.ms),

            const Spacer(),

            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 10),
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const VideoWorkoutScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6B5DD3),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  "Start Session Now",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().slideY(begin: 1.0, delay: 500.ms),

            TextButton(
              onPressed: () {
                // Return to main dashboard (pop until first)
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: Text(
                "Back to Home",
                style: GoogleFonts.poppins(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ).animate().fadeIn(delay: 600.ms),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: VIDEO WORKOUT SCREEN (LIVE)
// ---------------------------------------------------------------------------

class VideoWorkoutScreen extends StatefulWidget {
  const VideoWorkoutScreen({super.key});

  @override
  State<VideoWorkoutScreen> createState() => _VideoWorkoutScreenState();
}

class _VideoWorkoutScreenState extends State<VideoWorkoutScreen> {
  bool _isMuted = false;
  bool _isVideoOff = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Main Video Feed (Trainer)
          Positioned.fill(
            child: Image.network(
              "https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
              fit: BoxFit.cover,
            ),
          ),

          // 2. Gradient Overlay for Controls
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.3),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.6),
                  ],
                ),
              ),
            ),
          ),

          // 3. Top Header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.circle, color: Colors.white, size: 8).animate(onPlay: (c) => c.repeat(reverse: true)).fade(),
                        const SizedBox(width: 6),
                        Text(
                          "LIVE 24:12",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const FaIcon(FontAwesomeIcons.fire, color: Colors.orange, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          "320 Kcal",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. Floating User Camera (Self View)
          Positioned(
            right: 21, // 14 padding + 7 margin
            bottom: 120,
            child: Container(
              height: 140,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white, width: 2),
                image: const DecorationImage(
                  image: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().slideX(begin: 1.0),
          ),

          // 5. Bottom Controls
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlBtn(
                  icon: _isMuted ? Icons.mic_off : Icons.mic,
                  color: Colors.white.withValues(alpha: 0.3),
                  onTap: () => setState(() => _isMuted = !_isMuted),
                ),
                _buildControlBtn(
                  icon: Icons.call_end,
                  color: Colors.redAccent,
                  isLarge: true,
                  onTap: () => Navigator.pop(context),
                ),
                _buildControlBtn(
                  icon: _isVideoOff ? Icons.videocam_off : Icons.videocam,
                  color: Colors.white.withValues(alpha: 0.3),
                  onTap: () => setState(() => _isVideoOff = !_isVideoOff),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlBtn({required IconData icon, required Color color, required VoidCallback onTap, bool isLarge = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(isLarge ? 20 : 15),
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: isLarge ? 32 : 24),
      ),
    ).animate().scale(duration: 200.ms);
  }
}

// ---------------------------------------------------------------------------
// CUSTOM WIDGETS & PAINTERS (SHARED)
// ---------------------------------------------------------------------------

class TrainerScheduleCard extends StatelessWidget {
  final String name;
  final String details;
  final String imageUrl;
  final bool isFaded;
  final VoidCallback onTap;
  final int delay;

  const TrainerScheduleCard({
    super.key,
    required this.name,
    required this.details,
    required this.imageUrl,
    required this.onTap,
    this.isFaded = false,
    this.delay = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: isFaded ? 0.5 : 1.0,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(imageUrl),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      details,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (!isFaded)
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1);
  }
}

class StripedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.05)
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    // Draw diagonal lines
    for (double i = -size.height; i < size.width; i += 30) {
      canvas.drawLine(
        Offset(i, -50),
        Offset(i + size.height + 50, size.height + 50),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}