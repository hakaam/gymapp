import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';

// --- Constants & Styles ---
const Color kLimeGreen = Color(0xFFDFFF4F);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);
const Color kBorderGrey = Color(0xFFEEEEEE);

// Helper to calculate Alpha from Opacity (0.0 - 1.0) -> (0 - 255)
int _alphaFromOpacity(double opacity) {
  return (opacity * 255).round();
}

// --- Data Models ---

class Trainer {
  final String name;
  final String image;
  final double rating;
  final double price;
  final String description;
  late final bool isSelected;

  Trainer({
    required this.name,
    required this.image,
    required this.rating,
    required this.price,
    required this.description,
    this.isSelected = false,
  });
}

class TimeSlot {
  final String timeRange;
  late final bool isSelected;

  TimeSlot({required this.timeRange, this.isSelected = false});
}

class BookingDetails {
  final String trainerName;
  final String date;
  final String timeSlot;
  final String location;
  final double price;

  BookingDetails({
    required this.trainerName,
    required this.date,
    required this.timeSlot,
    required this.location,
    required this.price,
  });
}

// Dummy Data
final List<Trainer> trainersList = [
  Trainer(
    name: "Jerome Bell",
    image: "https://randomuser.me/api/portraits/men/33.jpg",
    rating: 4.52,
    price: 30,
    description: "16 years experience. Certified CrossFit Trainer Level 1-2 ...",
    isSelected: true,
  ),
  Trainer(
    name: "Cody Fisher",
    image: "https://randomuser.me/api/portraits/men/45.jpg",
    rating: 4.80,
    price: 45,
    description: "Expert in HIIT and weight lifting. 10 years experience.",
    isSelected: false,
  ),
  Trainer(
    name: "Theresa Webb",
    image: "https://randomuser.me/api/portraits/women/23.jpg",
    rating: 4.91,
    price: 50,
    description: "Yoga and Pilates specialist. Focus on flexibility.",
    isSelected: false,
  ),
];

final List<TimeSlot> timeSlotsList = [
  TimeSlot(timeRange: "09:00 - 10:00"),
  TimeSlot(timeRange: "10:00 - 11:00"),
  TimeSlot(timeRange: "12:00 - 13:00", isSelected: true),
  TimeSlot(timeRange: "14:00 - 15:00"),
  TimeSlot(timeRange: "16:00 - 17:00"),
  TimeSlot(timeRange: "18:00 - 19:00"),
];

// --- Main Screen ---

class BookingWorkoutScreen extends StatefulWidget {
  const BookingWorkoutScreen({super.key});

  @override
  State<BookingWorkoutScreen> createState() => _BookingWorkoutScreenState();
}

class _BookingWorkoutScreenState extends State<BookingWorkoutScreen> {
  DateTime _selectedDate = DateTime.now();
  Trainer? _selectedTrainer;
  TimeSlot? _selectedTimeSlot;

  @override
  void initState() {
    super.initState();
    // Set initial selections
    _selectedTrainer = trainersList.firstWhere((t) => t.isSelected);
    _selectedTimeSlot = timeSlotsList.firstWhere((t) => t.isSelected);
  }

  void _updateSelectedTrainer(Trainer trainer) {
    setState(() {
      for (var t in trainersList) {
        t.isSelected = false;
      }
      trainer.isSelected = true;
      _selectedTrainer = trainer;
    });
  }

  void _updateSelectedTimeSlot(TimeSlot slot) {
    setState(() {
      for (var t in timeSlotsList) {
        t.isSelected = false;
      }
      slot.isSelected = true;
      _selectedTimeSlot = slot;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Book Workout",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(delay: 100.ms),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kCardWhite,
              shape: BoxShape.circle,
              border: Border.all(color: kBorderGrey),
            ),
            child: const FaIcon(FontAwesomeIcons.bell, size: 18, color: kTextBlack),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Section with User
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundImage: const NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
                    ).animate().scale(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Welcome back!",
                            style: GoogleFonts.poppins(
                              color: kTextGrey,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "Ronald Richards",
                            style: GoogleFonts.poppins(
                              color: kTextBlack,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fade().slideX(),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: kCardWhite,
                        shape: BoxShape.circle,
                        border: Border.all(color: kBorderGrey),
                      ),
                      child: const FaIcon(FontAwesomeIcons.grip, size: 18, color: kTextBlack),
                    ).animate().scale(delay: 300.ms),
                  ],
                ),
              ),

              const SizedBox(height: 1),

              // 2. Title Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Booking workout",
                      style: GoogleFonts.poppins(
                        color: kTextBlack,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.sliders, size: 18, color: kTextBlack),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const FilterScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ).animate().fade().slideY(),

              // 3. Functional Calendar Card
              CalendarCard(
                onDateSelected: (date) {
                  setState(() {
                    _selectedDate = date;
                  });
                },
              ),

              // 4. Gym Location Card with Navigation
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const GymDetailsScreen()),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.fromLTRB(8, 3, 3, 8),
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: kCardWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: kBorderGrey),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: kLimeGreen.withAlpha(_alphaFromOpacity(0.2)),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const FaIcon(FontAwesomeIcons.dumbbell, color: Colors.green, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "MY GYM",
                              style: GoogleFonts.poppins(
                                color: kTextGrey,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                              ),
                            ),
                            Text(
                              "Chelsea Piers Fitness NYC",
                              style: GoogleFonts.poppins(
                                color: kTextBlack,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const FaIcon(FontAwesomeIcons.chevronRight, color: Colors.green, size: 16),
                    ],
                  ),
                ),
              ).animate().fade(delay: 300.ms).slideY(begin: 0.1),

              const SizedBox(height: 10),

              // 5. Personal Trainer Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Personal trainer",
                      style: GoogleFonts.poppins(
                        color: kTextBlack,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AllTrainersScreen()),
                        );
                      },
                      child: Text(
                        "View All",
                        style: GoogleFonts.poppins(
                          color: Colors.green,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: 400.ms),

              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  itemCount: trainersList.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TrainerDetailScreen(
                              trainer: trainersList[index],
                            ),
                          ),
                        );
                      },
                      child: TrainerCard(
                        trainer: trainersList[index],
                        onSelect: () => _updateSelectedTrainer(trainersList[index]),
                      ),
                    );
                  },
                ),
              ).animate().fade(delay: 500.ms).slideX(begin: 0.1),

              // Pagination Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(0, trainersList.length),
                ],
              ).animate().fade(delay: 600.ms),

              const SizedBox(height: 16),

              // 6. Time Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Time",
                      style: GoogleFonts.poppins(
                        color: kTextBlack,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const AllTimeSlotsScreen()),
                        );
                      },
                      child: Text(
                        "View All",
                        style: GoogleFonts.poppins(
                          color: Colors.green,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: 700.ms),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 3.5,
                  ),
                  itemCount: timeSlotsList.length > 4 ? 4 : timeSlotsList.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => _updateSelectedTimeSlot(timeSlotsList[index]),
                      child: TimeSlotCard(timeSlot: timeSlotsList[index]),
                    );
                  },
                ),
              ).animate().fade(delay: 800.ms).slideY(begin: 0.1),

              const SizedBox(height: 20),

              // 7. Book Now Button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      if (_selectedTrainer != null && _selectedTimeSlot != null) {
                        final bookingDetails = BookingDetails(
                          trainerName: _selectedTrainer!.name,
                          date: "${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}",
                          timeSlot: _selectedTimeSlot!.timeRange,
                          location: "Chelsea Piers Fitness NYC",
                          price: _selectedTrainer!.price,
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BookingConfirmationScreen(
                              bookingDetails: bookingDetails,
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(
                      "Book Now",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ).animate().fade(delay: 900.ms).slideY(begin: 0.2),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot(int currentIndex, int totalCount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalCount > 4 ? 4 : totalCount,
            (index) {
          bool isActive = index == 0;
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 6,
              width: isActive ? 24 : 6,
              decoration: BoxDecoration(
                color: isActive ? Colors.green : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- Component: Functional Calendar Card ---

class CalendarCard extends StatefulWidget {
  final Function(DateTime) onDateSelected;

  const CalendarCard({
    super.key,
    required this.onDateSelected
  });

  @override
  State<CalendarCard> createState() => _CalendarCardState();
}

class _CalendarCardState extends State<CalendarCard> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = DateTime.now();
  }

  void _previousMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1, 1);
    });
  }

  List<DateTime> _generateCalendarDays() {
    final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
    int daysToBacktrack = firstDayOfMonth.weekday - 1;
    final startDay = firstDayOfMonth.subtract(Duration(days: daysToBacktrack));
    return List.generate(42, (index) => startDay.add(Duration(days: index)));
  }

  String _formatMonthYear(DateTime date) {
    const months = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return "${months[date.month - 1]} ${date.year}";
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool _hasEvent(DateTime date) {
    return date.day % 3 == 0 || date.day % 7 == 0;
  }

  @override
  Widget build(BuildContext context) {
    final calendarDays = _generateCalendarDays();
    final weekDays = ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"];

    return Container(
      margin: const EdgeInsets.fromLTRB(8, 3, 8, 3),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: kBorderGrey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _formatMonthYear(_focusedDay),
                style: GoogleFonts.poppins(
                  color: Colors.green,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fade(),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left, size: 20, color: kTextBlack),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: _previousMonth,
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, size: 20, color: kTextBlack),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: _nextMonth,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weekDays.map((day) => Expanded(
              child: Center(
                child: Text(
                  day,
                  style: GoogleFonts.poppins(
                    color: kTextGrey,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )).toList(),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: calendarDays.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              final dayDate = calendarDays[index];
              final isSelected = _isSameDay(dayDate, _selectedDay);
              final isToday = _isSameDay(dayDate, DateTime.now());
              final isOutsideMonth = dayDate.month != _focusedDay.month;
              final hasEvent = _hasEvent(dayDate) && !isOutsideMonth;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedDay = dayDate;
                    if (dayDate.month < _focusedDay.month) _previousMonth();
                    if (dayDate.month > _focusedDay.month) _nextMonth();
                  });
                  widget.onDateSelected(dayDate);
                },
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isSelected ? kLimeGreen : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          border: (isToday && !isSelected)
                              ? Border.all(color: kLimeGreen, width: 1)
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          "${dayDate.day}",
                          style: GoogleFonts.poppins(
                            color: isSelected
                                ? kTextBlack
                                : (isOutsideMonth ? kTextGrey.withAlpha(_alphaFromOpacity(0.4)) : kTextBlack),
                            fontWeight: (isSelected || isToday) ? FontWeight.bold : FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (hasEvent)
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: isSelected ? kTextBlack : Colors.green,
                            shape: BoxShape.circle,
                          ),
                        )
                      else
                        const SizedBox(height: 4),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ).animate().fade().scale();
  }
}

// --- Component: Trainer Card ---

class TrainerCard extends StatelessWidget {
  final Trainer trainer;
  final VoidCallback? onSelect;

  const TrainerCard({super.key, required this.trainer, this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        border: trainer.isSelected
            ? Border.all(color: Colors.green, width: 2)
            : Border.all(color: kBorderGrey),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: trainer.image,
              width: 100,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    const FaIcon(FontAwesomeIcons.solidStar, size: 12, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(
                      "${trainer.rating}",
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                    const SizedBox(width: 12),
                    const FaIcon(FontAwesomeIcons.wallet, size: 12, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(
                      "\$${trainer.price.toInt()}/h",
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  trainer.name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kTextBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  trainer.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    color: kTextGrey,
                  ),
                ),
              ],
            ),
          ),
          if (trainer.isSelected)
            Container(
              margin: const EdgeInsets.only(left: 4),
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: kLimeGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check, size: 12, color: Colors.black),
            ),
        ],
      ),
    );
  }
}

// --- Component: Time Slot Card ---

class TimeSlotCard extends StatelessWidget {
  final TimeSlot timeSlot;

  const TimeSlotCard({super.key, required this.timeSlot});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: timeSlot.isSelected ? kLimeGreen : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: timeSlot.isSelected ? kLimeGreen : Colors.grey.withAlpha(_alphaFromOpacity(0.3)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: timeSlot.isSelected ? kTextBlack : kTextGrey,
              ),
            ),
            padding: const EdgeInsets.all(3),
            child: timeSlot.isSelected
                ? Container(
              decoration: const BoxDecoration(
                color: kTextBlack,
                shape: BoxShape.circle,
              ),
            )
                : null,
          ),
          Text(
            timeSlot.timeRange,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: kTextBlack,
              fontWeight: timeSlot.isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: TRAINER DETAIL SCREEN
// ---------------------------------------------------------------------------

class TrainerDetailScreen extends StatelessWidget {
  final Trainer trainer;

  const TrainerDetailScreen({super.key, required this.trainer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Trainer Profile",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.heart, color: Colors.green),
            onPressed: () {},
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 250,
              width: double.infinity,
              child: CachedNetworkImage(
                imageUrl: trainer.image,
                fit: BoxFit.cover,
              ),
            ).animate().fadeIn(duration: 600.ms),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        trainer.name,
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: kTextBlack,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: kLimeGreen,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "\$${trainer.price.toInt()}/hour",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 300.ms),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const FaIcon(FontAwesomeIcons.solidStar, size: 16, color: Colors.green),
                      const SizedBox(width: 4),
                      Text(
                        "${trainer.rating}",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "(124 reviews)",
                        style: GoogleFonts.poppins(
                          color: kTextGrey,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 24),

                  Text(
                    "About",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 8),

                  Text(
                    "${trainer.description} Specializes in strength training, HIIT, and functional fitness. Certified personal trainer with a passion for helping clients achieve their goals.",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      height: 1.5,
                      color: kTextGrey,
                    ),
                  ).animate().fadeIn(delay: 600.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Specialties",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 700.ms),

                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    children: [
                      _buildSpecialtyChip("Strength Training"),
                      _buildSpecialtyChip("HIIT"),
                      _buildSpecialtyChip("CrossFit"),
                      _buildSpecialtyChip("Weight Loss"),
                      _buildSpecialtyChip("Functional Training"),
                    ],
                  ).animate().fadeIn(delay: 800.ms),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Book This Trainer",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecialtyChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(fontSize: 12),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: GYM DETAILS SCREEN
// ---------------------------------------------------------------------------

class GymDetailsScreen extends StatelessWidget {
  const GymDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Gym Details",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&q=80&w=800'),
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn(duration: 600.ms),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Chelsea Piers Fitness",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const FaIcon(FontAwesomeIcons.locationDot, size: 14, color: Colors.green),
                      const SizedBox(width: 4),
                      Text(
                        "23rd Street, New York, NY",
                        style: GoogleFonts.poppins(color: kTextGrey),
                      ),
                    ],
                  ).animate().fadeIn(delay: 300.ms),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      _buildInfoChip(FontAwesomeIcons.dumbbell, "Full Equipment"),
                      const SizedBox(width: 8),
                      _buildInfoChip(FontAwesomeIcons.wifi, "Free WiFi"),
                    ],
                  ).animate().fadeIn(delay: 400.ms),

                  const SizedBox(height: 24),

                  Text(
                    "About",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 8),

                  Text(
                    "Chelsea Piers Fitness is a premier fitness facility located in the heart of Chelsea. With state-of-the-art equipment, expert trainers, and a variety of classes, we provide everything you need to reach your fitness goals.",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      height: 1.5,
                      color: kTextGrey,
                    ),
                  ).animate().fadeIn(delay: 600.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Amenities",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 700.ms),

                  const SizedBox(height: 12),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    childAspectRatio: 3,
                    children: [
                      _buildAmenityItem(FontAwesomeIcons.dumbbell, "Free Weights"),
                      _buildAmenityItem(FontAwesomeIcons.personRunning, "Cardio Zone"),
                      _buildAmenityItem(FontAwesomeIcons.water, "Sauna"),
                      _buildAmenityItem(FontAwesomeIcons.shower, "Locker Rooms"),
                      _buildAmenityItem(FontAwesomeIcons.wifi, "Free WiFi"),
                      _buildAmenityItem(FontAwesomeIcons.bottleWater, "Water Station"),
                    ],
                  ).animate().fadeIn(delay: 800.ms),

                  const SizedBox(height: 24),

                  Text(
                    "Hours",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: 900.ms),

                  const SizedBox(height: 12),

                  _buildHoursRow("Monday - Friday", "5:00 AM - 11:00 PM"),
                  _buildHoursRow("Saturday", "7:00 AM - 9:00 PM"),
                  _buildHoursRow("Sunday", "8:00 AM - 8:00 PM"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FaIcon(icon, size: 12, color: Colors.green),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenityItem(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          FaIcon(icon, size: 14, color: Colors.green),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.poppins(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildHoursRow(String day, String hours) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          Text(hours, style: GoogleFonts.poppins(color: kTextGrey)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: ALL TRAINERS SCREEN
// ---------------------------------------------------------------------------

class AllTrainersScreen extends StatelessWidget {
  const AllTrainersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "All Trainers",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.sliders, color: Colors.green),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: kCardWhite,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: kBorderGrey),
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search trainers...",
                    hintStyle: GoogleFonts.poppins(color: kTextGrey),
                    border: InputBorder.none,
                    icon: const FaIcon(FontAwesomeIcons.magnifyingGlass, size: 16, color: Colors.green),
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(),

              const SizedBox(height: 20),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip("All", true),
                    _buildFilterChip("Strength", false),
                    _buildFilterChip("Yoga", false),
                    _buildFilterChip("HIIT", false),
                    _buildFilterChip("Cardio", false),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 20),

              // Trainers List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: trainersList.length + 2,
                itemBuilder: (context, index) {
                  if (index < trainersList.length) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TrainerDetailScreen(
                              trainer: trainersList[index],
                            ),
                          ),
                        );
                      },
                      child: _buildTrainerListItem(trainersList[index], index),
                    );
                  } else {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: kCardWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: kBorderGrey),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: kLimeGreen.withAlpha(_alphaFromOpacity(0.2)),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const FaIcon(FontAwesomeIcons.plus, color: Colors.green),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            "Load More",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: (300 + (index * 50)).ms);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.green : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: isSelected ? Colors.green : kBorderGrey,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: isSelected ? Colors.white : kTextBlack,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildTrainerListItem(Trainer trainer, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorderGrey),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: trainer.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trainer.name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const FaIcon(FontAwesomeIcons.solidStar, size: 12, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(
                      "${trainer.rating}",
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 12),
                    const FaIcon(FontAwesomeIcons.wallet, size: 12, color: Colors.green),
                    const SizedBox(width: 4),
                    Text(
                      "\$${trainer.price.toInt()}/h",
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  trainer.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          const FaIcon(FontAwesomeIcons.chevronRight, size: 16, color: Colors.green),
        ],
      ),
    ).animate().fadeIn(delay: (300 + (index * 50)).ms).slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 5: ALL TIME SLOTS SCREEN
// ---------------------------------------------------------------------------

class AllTimeSlotsScreen extends StatefulWidget {
  const AllTimeSlotsScreen({super.key});

  @override
  State<AllTimeSlotsScreen> createState() => _AllTimeSlotsScreenState();
}

class _AllTimeSlotsScreenState extends State<AllTimeSlotsScreen> {
  final List<TimeSlot> _timeSlots = List.from(timeSlotsList);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Select Time",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Morning",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 12),

              _buildTimeSlotGroup(["06:00 - 07:00", "07:00 - 08:00", "08:00 - 09:00", "09:00 - 10:00"], 0),

              const SizedBox(height: 20),

              Text(
                "Afternoon",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: 12),

              _buildTimeSlotGroup(["12:00 - 13:00", "13:00 - 14:00", "14:00 - 15:00", "15:00 - 16:00"], 1),

              const SizedBox(height: 20),

              Text(
                "Evening",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 12),

              _buildTimeSlotGroup(["17:00 - 18:00", "18:00 - 19:00", "19:00 - 20:00", "20:00 - 21:00"], 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSlotGroup(List<String> slots, int groupIndex) {
    return Column(
      children: List.generate(slots.length, (index) {
        final timeSlot = slots[index];
        final isSelected = _timeSlots.any((t) => t.timeRange == timeSlot && t.isSelected);

        return GestureDetector(
          onTap: () {
            setState(() {
              for (var slot in _timeSlots) {
                slot.isSelected = slot.timeRange == timeSlot;
              }
            });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? kLimeGreen : kCardWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? kLimeGreen : kBorderGrey,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  timeSlot,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (isSelected)
                  const FaIcon(Icons.check, size: 16, color: Colors.black),
              ],
            ),
          ),
        ).animate().fadeIn(delay: (400 + (groupIndex * 100) + (index * 50)).ms).slideX(begin: 0.1);
      }),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 6: FILTER SCREEN
// ---------------------------------------------------------------------------

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  RangeValues _priceRange = const RangeValues(20, 100);
  double _ratingFilter = 4.5;
  final List<String> _selectedSpecialties = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Filters",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _priceRange = const RangeValues(20, 100);
                _ratingFilter = 4.5;
                _selectedSpecialties.clear();
              });
            },
            child: Text(
              "Reset",
              style: GoogleFonts.poppins(color: Colors.green),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Price Range",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 16),

              RangeSlider(
                values: _priceRange,
                min: 0,
                max: 200,
                divisions: 40,
                activeColor: Colors.green,
                onChanged: (values) {
                  setState(() {
                    _priceRange = values;
                  });
                },
              ).animate().fadeIn(delay: 300.ms),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "\$${_priceRange.start.round()}",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "\$${_priceRange.end.round()}",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                  ),
                ],
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 24),

              Text(
                "Minimum Rating",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _ratingFilter,
                      min: 0,
                      max: 5,
                      divisions: 10,
                      activeColor: Colors.green,
                      onChanged: (value) {
                        setState(() {
                          _ratingFilter = value;
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: kLimeGreen,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "${_ratingFilter.toStringAsFixed(1)}+",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 600.ms),

              const SizedBox(height: 24),

              Text(
                "Specialties",
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ).animate().fadeIn(delay: 700.ms),

              const SizedBox(height: 16),

              Wrap(
                spacing: 8,
                children: [
                  _buildSpecialtyFilter("Strength Training"),
                  _buildSpecialtyFilter("HIIT"),
                  _buildSpecialtyFilter("Yoga"),
                  _buildSpecialtyFilter("Pilates"),
                  _buildSpecialtyFilter("Cardio"),
                  _buildSpecialtyFilter("Weight Loss"),
                  _buildSpecialtyFilter("CrossFit"),
                  _buildSpecialtyFilter("Zumba"),
                ],
              ).animate().fadeIn(delay: 800.ms),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Apply Filters",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpecialtyFilter(String specialty) {
    final isSelected = _selectedSpecialties.contains(specialty);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedSpecialties.remove(specialty);
          } else {
            _selectedSpecialties.add(specialty);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? Colors.green : kBorderGrey,
          ),
        ),
        child: Text(
          specialty,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.white : kTextBlack,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 7: BOOKING CONFIRMATION SCREEN
// ---------------------------------------------------------------------------

class BookingConfirmationScreen extends StatelessWidget {
  final BookingDetails bookingDetails;

  const BookingConfirmationScreen({super.key, required this.bookingDetails});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Confirm Booking",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Success Animation
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: kLimeGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 80,
                  color: Colors.black,
                ),
              ).animate().scale(delay: 200.ms, curve: Curves.elasticOut),

              const SizedBox(height: 24),

              Text(
                "Booking Confirmed!",
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: 400.ms),

              const SizedBox(height: 8),

              Text(
                "Your workout session has been booked successfully",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  color: kTextGrey,
                ),
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 30),

              // Booking Details Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kCardWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: kBorderGrey),
                ),
                child: Column(
                  children: [
                    _buildDetailRow("Trainer", bookingDetails.trainerName, 0),
                    _buildDetailRow("Date", bookingDetails.date, 1),
                    _buildDetailRow("Time", bookingDetails.timeSlot, 2),
                    _buildDetailRow("Location", bookingDetails.location, 3),
                    _buildDetailRow("Price", "\$${bookingDetails.price}/hour", 4),
                    const Divider(height: 24),
                    _buildDetailRow(
                      "Total",
                      "\$${bookingDetails.price}",
                      5,
                      isTotal: true,
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.green),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        "Home",
                        style: GoogleFonts.poppins(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UpcomingSessionsScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        "View Sessions",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, int index, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              color: kTextGrey,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              fontSize: isTotal ? 18 : 14,
              color: isTotal ? Colors.green : kTextBlack,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (600 + (index * 50)).ms).slideX(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 8: UPCOMING SESSIONS SCREEN
// ---------------------------------------------------------------------------

class UpcomingSessionsScreen extends StatelessWidget {
  const UpcomingSessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "My Sessions",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: kTextBlack,
          ),
        ).animate().fadeIn(delay: 100.ms),
        actions: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.calendar, color: Colors.green),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Upcoming Sessions
              _buildSessionCard(
                "Jerome Bell",
                "Today, 12:00 - 13:00",
                "Strength Training",
                true,
                0,
              ),
              _buildSessionCard(
                "Cody Fisher",
                "Tomorrow, 10:00 - 11:00",
                "HIIT Workout",
                true,
                1,
              ),
              _buildSessionCard(
                "Theresa Webb",
                "Wed, 09:00 - 10:00",
                "Yoga Flow",
                true,
                2,
              ),

              const SizedBox(height: 24),

              // Past Sessions Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Past Sessions",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ).animate().fadeIn(delay: 500.ms),

              const SizedBox(height: 12),

              // Past Sessions
              _buildSessionCard(
                "Jerome Bell",
                "Yesterday, 12:00 - 13:00",
                "Strength Training",
                false,
                3,
              ),
              _buildSessionCard(
                "Cody Fisher",
                "Mar 15, 10:00 - 11:00",
                "HIIT Workout",
                false,
                4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSessionCard(String trainer, String dateTime, String type, bool isUpcoming, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kBorderGrey),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: kLimeGreen.withAlpha(_alphaFromOpacity(0.2)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const FaIcon(FontAwesomeIcons.dumbbell, color: Colors.green, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trainer,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dateTime,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: kTextGrey,
                  ),
                ),
                Text(
                  type,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (isUpcoming)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: kLimeGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                "Upcoming",
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    ).animate().fadeIn(delay: (300 + (index * 50)).ms).slideX(begin: 0.1);
  }
}