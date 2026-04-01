import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';

// --- Constants & Styles (Light Theme) ---
const Color kLimeGreen = Color(0xFFDFFF4F);
const Color kRedAction = Color(0xFFFF4B4B); // Color from the "Cancel booking" button
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kBackgroundGrey = Color(0xFFF5F5F5); // Light grey for inputs/backgrounds

// Helper to calculate Alpha from Opacity (0.0 - 1.0) -> (0 - 255)

// --- Data Models & Enums ---

enum BookingStatus {
  upcoming,
  past,
  cancelled
}

class Booking {
  final String id;
  final String title;
  final String trainerName;
  final String trainerImage;
  final DateTime dateTime;
  final String location;
  final BookingStatus status;
  final bool isRefundable; // Determines which dialog message to show

  Booking({
    required this.id,
    required this.title,
    required this.trainerName,
    required this.trainerImage,
    required this.dateTime,
    required this.location,
    required this.status,
    this.isRefundable = true,
  });
}

// Dummy Data
final List<Booking> allBookings = [
  Booking(
    id: "1",
    title: "Strength Training",
    trainerName: "David Lewis",
    trainerImage: "https://randomuser.me/api/portraits/men/32.jpg",
    dateTime: DateTime.now().add(const Duration(hours: 4)), // Future > 2 hours
    location: "Studio A",
    status: BookingStatus.upcoming,
    isRefundable: true,
  ),
  Booking(
    id: "2",
    title: "High Intensity Cardio",
    trainerName: "Sarah Connor",
    trainerImage: "https://randomuser.me/api/portraits/women/44.jpg",
    dateTime: DateTime.now().add(const Duration(minutes: 90)), // Future < 2 hours
    location: "Studio B",
    status: BookingStatus.upcoming,
    isRefundable: false, // Late cancellation scenario
  ),
  Booking(
    id: "3",
    title: "Yoga Flow",
    trainerName: "Emily Clarke",
    trainerImage: "https://randomuser.me/api/portraits/women/65.jpg",
    dateTime: DateTime.now().subtract(const Duration(days: 1)),
    location: "Studio C",
    status: BookingStatus.past,
  ),
  Booking(
    id: "4",
    title: "CrossFit Basics",
    trainerName: "Mike Ross",
    trainerImage: "https://randomuser.me/api/portraits/men/22.jpg",
    dateTime: DateTime.now().subtract(const Duration(days: 3)),
    location: "Studio A",
    status: BookingStatus.past,
  ),
  Booking(
    id: "5",
    title: "Pilates Core Session",
    trainerName: "Olivia Brown",
    trainerImage: "https://randomuser.me/api/portraits/women/12.jpg",
    dateTime: DateTime.now().add(const Duration(hours: 6)),
    location: "Studio D",
    status: BookingStatus.upcoming,
    isRefundable: true,
  ),
  Booking(
    id: "6",
    title: "Boxing Fundamentals",
    trainerName: "James Anderson",
    trainerImage: "https://randomuser.me/api/portraits/men/45.jpg",
    dateTime: DateTime.now().add(const Duration(hours: 1, minutes: 30)),
    location: "Studio B",
    status: BookingStatus.upcoming,
    isRefundable: false,
  ),
  Booking(
    id: "7",
    title: "Zumba Dance Fitness",
    trainerName: "Sophia Martinez",
    trainerImage: "https://randomuser.me/api/portraits/women/28.jpg",
    dateTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
    location: "Studio C",
    status: BookingStatus.upcoming,
    isRefundable: true,
  ),
  Booking(
    id: "8",
    title: "HIIT Advanced",
    trainerName: "Daniel Carter",
    trainerImage: "https://randomuser.me/api/portraits/men/18.jpg",
    dateTime: DateTime.now().add(const Duration(minutes: 45)),
    location: "Studio A",
    status: BookingStatus.upcoming,
    isRefundable: false,
  ),
  Booking(
    id: "9",
    title: "Morning Meditation",
    trainerName: "Ava Thompson",
    trainerImage: "https://randomuser.me/api/portraits/women/36.jpg",
    dateTime: DateTime.now().subtract(const Duration(hours: 5)),
    location: "Studio D",
    status: BookingStatus.past,
  ),
  Booking(
    id: "10",
    title: "Functional Training",
    trainerName: "William Scott",
    trainerImage: "https://randomuser.me/api/portraits/men/55.jpg",
    dateTime: DateTime.now().subtract(const Duration(days: 2)),
    location: "Studio B",
    status: BookingStatus.past,
  ),
  Booking(
    id: "11",
    title: "Stretch & Mobility",
    trainerName: "Isabella Moore",
    trainerImage: "https://randomuser.me/api/portraits/women/52.jpg",
    dateTime: DateTime.now().add(const Duration(hours: 3)),
    location: "Studio C",
    status: BookingStatus.upcoming,
    isRefundable: true,
  ),
  Booking(
    id: "12",
    title: "Powerlifting Session",
    trainerName: "Benjamin Hall",
    trainerImage: "https://randomuser.me/api/portraits/men/60.jpg",
    dateTime: DateTime.now().add(const Duration(days: 2)),
    location: "Studio A",
    status: BookingStatus.upcoming,
    isRefundable: true,
  ),
  Booking(
    id: "13",
    title: "Evening Cardio Blast",
    trainerName: "Mia Walker",
    trainerImage: "https://randomuser.me/api/portraits/women/21.jpg",
    dateTime: DateTime.now().subtract(const Duration(days: 4)),
    location: "Studio D",
    status: BookingStatus.past,
  ),
  Booking(
    id: "14",
    title: "TRX Suspension Training",
    trainerName: "Henry Young",
    trainerImage: "https://randomuser.me/api/portraits/men/41.jpg",
    dateTime: DateTime.now().add(const Duration(hours: 8)),
    location: "Studio B",
    status: BookingStatus.upcoming,
    isRefundable: true,
  ),
];

// ---------------------------------------------------------------------------
// SCREEN 1: BOOKINGS LIST
// ---------------------------------------------------------------------------

class BookingsScreenmnn extends StatefulWidget {
  const BookingsScreenmnn({super.key});

  @override
  State<BookingsScreenmnn> createState() => _BookingsScreenmnnState();
}

class _BookingsScreenmnnState extends State<BookingsScreenmnn> {
  // 0 = Past, 1 = Upcoming (Default)
  int _selectedIndex = 1;

  // Filter lists
  List<Booking> get _currentList {
    if (_selectedIndex == 0) {
      return allBookings.where((b) => b.status == BookingStatus.past).toList();
    } else {
      return allBookings.where((b) => b.status == BookingStatus.upcoming).toList();
    }
  }

  void _showCancelDialog(BuildContext context, Booking booking) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return CancelBookingSheet(booking: booking);
      },
    );
  }

  void _navigateToDetail(Booking booking) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingDetailScreen(booking: booking),
      ),
    );
  }

  void _navigateToPaymentMethods() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PaymentMethodsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        automaticallyImplyLeading: false,
        leading: BackButton(),
        title: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Text(
            "Bookings",
            style: GoogleFonts.poppins(
              color: kTextBlack,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fade().slideX(),
        ),
        actions: [
          IconButton(
            onPressed: _navigateToPaymentMethods,
            icon: const Icon(Icons.credit_card, color: kTextBlack),
          ).animate().scale(delay: 200.ms),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Toggle Tabs (Past / Upcoming)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEEEEEE), // Light grey track
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                _buildTabButton("Past", 0),
                _buildTabButton("Upcoming", 1),
              ],
            ),
          ).animate().fade().slideY(begin: -0.2),

          // List of Bookings
          Expanded(
            child: ListView.builder(
              itemCount: _currentList.length,
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              itemBuilder: (context, index) {
                final booking = _currentList[index];
                return GestureDetector(
                  onTap: () => _navigateToDetail(booking),
                  child: _buildBookingCard(booking, index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String text, int index) {
    final bool isSelected = _selectedIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? kLimeGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: GoogleFonts.poppins(
              color: kTextBlack,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBookingCard(Booking booking, int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                booking.title,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: kTextBlack,
                ),
              ),
              // Optional Status Indicator
              if (booking.status == BookingStatus.upcoming)
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: kLimeGreen.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.fitness_center, size: 12, color: Colors.black54),
                )
            ],
          ),
          const SizedBox(height: 6),

          // Trainer Info
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: CachedNetworkImageProvider(booking.trainerImage),
              ),
              const SizedBox(width: 8),
              Text(
                booking.trainerName,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: kTextGrey,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          // Details Row (Date, Time, Location)
          Row(
            children: [
              _buildIconDetail(FontAwesomeIcons.calendar, _formatDate(booking.dateTime)),
              const SizedBox(width: 12),
              _buildIconDetail(FontAwesomeIcons.clock, _formatTime(booking.dateTime)),
              const SizedBox(width: 12),
              _buildIconDetail(FontAwesomeIcons.locationDot, booking.location),
            ],
          ),

          // Cancel Button (Only for Upcoming)
          if (booking.status == BookingStatus.upcoming) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF5F5F5), // Light grey bg
                  foregroundColor: kTextBlack,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => _showCancelDialog(context, booking),
                child: Text(
                  "Cancel",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    ).animate().fade(duration: 400.ms, delay: (100 * index).ms).slideY(begin: 0.1);
  }

  Widget _buildIconDetail(IconData icon, String text) {
    return Row(
      children: [
        FaIcon(icon, size: 12, color: kTextGrey),
        const SizedBox(width: 6),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: kTextGrey,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime dt) {
    const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    const weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return "${weekdays[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}";
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final amPm = dt.hour >= 12 ? "PM" : "AM";
    final minute = dt.minute.toString().padLeft(2, '0');
    return "$hour:$minute $amPm";
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: BOOKING DETAIL SCREEN
// ---------------------------------------------------------------------------

class BookingDetailScreen extends StatelessWidget {
  final Booking booking;

  const BookingDetailScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Class Details",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Hero Image Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
                image: DecorationImage(
                  image: CachedNetworkImageProvider(booking.trainerImage),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.6),
                    ],
                  ),
                ),
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(20),
                child: Text(
                  booking.title,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().fadeIn().slideY(begin: 0.1),

            const SizedBox(height: 24),

            // Trainer Info Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    backgroundImage: CachedNetworkImageProvider(booking.trainerImage),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.trainerName,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: kTextBlack,
                        ),
                      ),
                      Text(
                        "Professional Trainer",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: kTextGrey,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: kLimeGreen.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.message, color: Colors.green, size: 20),
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms),

            const SizedBox(height: 24),

            // Info Grid
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kCardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildDetailRow(Icons.calendar_today, "Date", _formatDate(booking.dateTime)),
                  const Divider(height: 24),
                  _buildDetailRow(Icons.access_time, "Time", _formatTime(booking.dateTime)),
                  const Divider(height: 24),
                  _buildDetailRow(Icons.location_on, "Location", booking.location),
                  const Divider(height: 24),
                  _buildDetailRow(Icons.info_outline, "Status", booking.status.name.toUpperCase(), isStatus: true),
                ],
              ),
            ).animate().slideY(begin: 0.2, delay: 300.ms),

            const SizedBox(height: 30),

            // Action Buttons
            if (booking.status == BookingStatus.upcoming)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 7),
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      backgroundColor: Colors.transparent,
                      builder: (context) => CancelBookingSheet(booking: booking),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kRedAction,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    "Cancel Booking",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ).animate().fade(delay: 400.ms),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value, {bool isStatus = false}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: kBackgroundGrey,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: kTextBlack),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(color: kTextGrey, fontSize: 12),
            ),
            Text(
              value,
              style: GoogleFonts.poppins(
                color: isStatus
                    ? (value == "UPCOMING" ? Colors.green : Colors.grey)
                    : kTextBlack,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _formatDate(DateTime dt) {
    const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
    const weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
    return "${weekdays[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}, ${dt.year}";
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final amPm = dt.hour >= 12 ? "PM" : "AM";
    final minute = dt.minute.toString().padLeft(2, '0');
    return "$hour:$minute $amPm";
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: PAYMENT METHODS MANAGEMENT
// ---------------------------------------------------------------------------

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Payment Methods",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Add New Card Button
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.withValues(alpha: 0.3), style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_circle_outline, color: kTextGrey, size: 30),
                    const SizedBox(height: 8),
                    Text(
                      "Add New Card",
                      style: GoogleFonts.poppins(color: kTextGrey, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ).animate().fade(),

            const SizedBox(height: 24),

            // Existing Cards
            _buildCardItem(
              "MasterCard",
              "**** **** **** 5928",
              "Exp: 12/24",
              const Color(0xFF1A1F71),
            ),
            _buildCardItem(
              "Visa",
              "**** **** **** 1234",
              "Exp: 09/25",
              const Color(0xFF192126),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardItem(String type, String number, String exp, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            type == "MasterCard" ? FontAwesomeIcons.ccMastercard : FontAwesomeIcons.ccVisa,
            color: Colors.white,
            size: 32,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  number,
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 14,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  exp,
                  style: GoogleFonts.poppins(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),
    ).animate().slideX(begin: 0.1, duration: 400.ms);
  }
}

// --- Component: Cancel Booking Bottom Sheet ---

class CancelBookingSheet extends StatelessWidget {
  final Booking booking;

  const CancelBookingSheet({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    // Determining message based on time (simulated by isRefundable property)
    final String warningText = booking.isRefundable
        ? "Are you sure you want to cancel this booking? 1 credit will be returned."
        : "Are you sure you want to cancel this booking? There are less than two hours until the class starts, so one credit won't be returned.";

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: kCardWhite, // White background for Light Theme
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Cancel booking?",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kTextBlack,
                ),
              ),
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.xmark, size: 20, color: kTextGrey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            warningText,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: kTextGrey,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              // Keep Booking Button
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.withValues(alpha: 0.3)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Keep booking",
                    style: GoogleFonts.poppins(
                      color: kTextBlack,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Cancel Booking Button
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kRedAction,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    // Logic to cancel
                    Navigator.pop(context);
                    // Could show confirmation here
                  },
                  child: Text(
                    "Cancel booking",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16), // Bottom safety padding
        ],
      ),
    ).animate().moveY(begin: 100, end: 0, duration: 300.ms, curve: Curves.easeOut);
  }
}