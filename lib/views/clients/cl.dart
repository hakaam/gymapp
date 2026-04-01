import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// ---------------------------------------------------------------------------
// CONSTANTS & THEME
// ---------------------------------------------------------------------------

const Color kPrimaryPurple = Color(0xFF7F56D9);
const Color kBgGrey = Color(0xFFF9FAFB);
const Color kTextBlack = Color(0xFF101828);
const Color kTextGrey = Color(0xFF667085);
const Color kCardWhite = Colors.white;

// ---------------------------------------------------------------------------
// DATA MODELS
// ---------------------------------------------------------------------------

enum ClientTabStatus {
  active,
  completed,
  urgent,
}

class Client {
  final String name;
  final String id;
  final String imageUrl;
  final bool isOnline;
  final ClientTabStatus status;
  final String sessionStatus;
  final String progressLabel;
  final String lastSessionDate;
  final String? nextSessionDate;

  Client({
    required this.name,
    required this.id,
    required this.imageUrl,
    required this.isOnline,
    required this.status,
    required this.sessionStatus,
    required this.progressLabel,
    required this.lastSessionDate,
    this.nextSessionDate,
  });
}

class SessionNote {
  final String day;
  final String month;
  final String year;
  final String title;
  final List<String> points;

  SessionNote({
    required this.day,
    required this.month,
    required this.year,
    required this.title,
    required this.points,
  });
}

class TestResult {
  final String day;
  final String month;
  final String year;
  final String title;
  final String statusText;
  final Color statusColor;
  final String description;

  TestResult({
    required this.day,
    required this.month,
    required this.year,
    required this.title,
    required this.statusText,
    required this.statusColor,
    required this.description,
  });
}

// ---------------------------------------------------------------------------
// SCREEN 1: CLIENTS LIST SCREEN
// ---------------------------------------------------------------------------

class ClientsListScreen extends StatefulWidget {
  const ClientsListScreen({super.key});

  @override
  State<ClientsListScreen> createState() => _ClientsListScreenState();
}

class _ClientsListScreenState extends State<ClientsListScreen> {
  ClientTabStatus _selectedTab = ClientTabStatus.active;

  final List<Client> _clients = [
    Client(
      name: "Amir Maher",
      id: "#10245",
      imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
      isOnline: true,
      status: ClientTabStatus.active,
      sessionStatus: "Active",
      progressLabel: "Noticeable improvement",
      lastSessionDate: "21 Dec 2025",
      nextSessionDate: "23 Dec 2025",
    ),
    Client(
      name: "Sarah Jenkins",
      id: "#88219",
      imageUrl: "https://randomuser.me/api/portraits/women/44.jpg",
      isOnline: true,
      status: ClientTabStatus.active,
      sessionStatus: "Active",
      progressLabel: "Steady progress",
      lastSessionDate: "20 Dec 2025",
      nextSessionDate: "24 Dec 2025",
    ),
    Client(
      name: "Michael Ross",
      id: "#99123",
      imageUrl: "https://randomuser.me/api/portraits/men/11.jpg",
      isOnline: false,
      status: ClientTabStatus.completed,
      sessionStatus: "Completed",
      progressLabel: "Goal achieved",
      lastSessionDate: "15 Nov 2025",
    ),
    Client(
      name: "Jessica Pearson",
      id: "#77210",
      imageUrl: "https://randomuser.me/api/portraits/women/65.jpg",
      isOnline: false,
      status: ClientTabStatus.urgent,
      sessionStatus: "Pending",
      progressLabel: "Needs attention",
      lastSessionDate: "01 Dec 2025",
    ),
    Client(
      name: "Daniel Cooper",
      id: "#55421",
      imageUrl: "https://randomuser.me/api/portraits/men/45.jpg",
      isOnline: true,
      status: ClientTabStatus.active,
      sessionStatus: "Active",
      progressLabel: "Strength increasing",
      lastSessionDate: "19 Dec 2025",
      nextSessionDate: "22 Dec 2025",
    ),
    Client(
      name: "Olivia Martinez",
      id: "#66734",
      imageUrl: "https://randomuser.me/api/portraits/women/28.jpg",
      isOnline: false,
      status: ClientTabStatus.active,
      sessionStatus: "Active",
      progressLabel: "Weight loss on track",
      lastSessionDate: "18 Dec 2025",
      nextSessionDate: "23 Dec 2025",
    ),
    Client(
      name: "Ethan Walker",
      id: "#77890",
      imageUrl: "https://randomuser.me/api/portraits/men/18.jpg",
      isOnline: true,
      status: ClientTabStatus.urgent,
      sessionStatus: "Missed Session",
      progressLabel: "Follow-up required",
      lastSessionDate: "17 Dec 2025",
    ),
    Client(
      name: "Sophia Turner",
      id: "#88901",
      imageUrl: "https://randomuser.me/api/portraits/women/36.jpg",
      isOnline: false,
      status: ClientTabStatus.completed,
      sessionStatus: "Completed",
      progressLabel: "Excellent transformation",
      lastSessionDate: "30 Nov 2025",
    ),
    Client(
      name: "Liam Anderson",
      id: "#99012",
      imageUrl: "https://randomuser.me/api/portraits/men/55.jpg",
      isOnline: true,
      status: ClientTabStatus.active,
      sessionStatus: "Active",
      progressLabel: "Endurance improving",
      lastSessionDate: "20 Dec 2025",
      nextSessionDate: "26 Dec 2025",
    ),
    Client(
      name: "Ava Thompson",
      id: "#44321",
      imageUrl: "https://randomuser.me/api/portraits/women/52.jpg",
      isOnline: false,
      status: ClientTabStatus.urgent,
      sessionStatus: "Pending Review",
      progressLabel: "Diet adjustment needed",
      lastSessionDate: "10 Dec 2025",
    ),
    Client(
      name: "Noah Bennett",
      id: "#55678",
      imageUrl: "https://randomuser.me/api/portraits/men/60.jpg",
      isOnline: true,
      status: ClientTabStatus.completed,
      sessionStatus: "Completed",
      progressLabel: "Target reached",
      lastSessionDate: "05 Dec 2025",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    List<Client> filteredClients = _clients
        .where((c) => c.status == _selectedTab)
        .toList();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: kTextBlack, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: Text(
          "My Clients",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: kPrimaryPurple.withValues(alpha: 0.1),
              child: const Icon(Icons.add, color: kPrimaryPurple),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.only(top: 8, bottom: 8, right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: kCardWhite,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: kTextGrey),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search client...",
                              hintStyle: GoogleFonts.poppins(color: kTextGrey),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 40,
                  width: 40,
                  margin: const EdgeInsets.only(top: 8, bottom: 8),
                  decoration: const BoxDecoration(
                    color: kPrimaryPurple,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: FaIcon(FontAwesomeIcons.sliders, color: Colors.white, size: 20),
                  ),
                ).animate().scale(delay: 200.ms),
              ],
            ),
          ),

          // Custom Tab Bar
          Container(
            height: 35,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(
              children: [
                _buildTabItem("Active", ClientTabStatus.active),
                _buildTabItem("Completed", ClientTabStatus.completed),
                _buildTabItem("Urgent", ClientTabStatus.urgent),
              ],
            ),
          ).animate().fadeIn().slideY(begin: 0.1),

          // Client List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 10, left: 7, right: 7),
              itemCount: filteredClients.length,
              itemBuilder: (context, index) {
                return _ClientCard(
                  client: filteredClients[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ClientProfileScreen(client: filteredClients[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, ClientTabStatus status) {
    bool isSelected = _selectedTab == status;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = status;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: isSelected ? kCardWhite : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ]
                : [],
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: isSelected ? kPrimaryPurple : kTextGrey,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

class _ClientCard extends StatelessWidget {
  final Client client;
  final VoidCallback onTap;

  const _ClientCard({required this.client, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.08),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundImage: NetworkImage(client.imageUrl),
                    ),
                    if (client.isOnline)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        client.name,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: kTextBlack,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "ID: ",
                            style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                          ),
                          Text(
                            client.id,
                            style: GoogleFonts.poppins(
                                fontSize: 12, fontWeight: FontWeight.w600, color: kTextBlack),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16, color: kTextGrey),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12.0),
              child: Divider(height: 1),
            ),
            _buildInfoRow("Status:", client.sessionStatus),
            const SizedBox(height: 8),
            _buildInfoRow("Progress:", client.progressLabel, isBoldValue: true),
            const SizedBox(height: 8),
            _buildInfoRow("Last Session:", client.lastSessionDate),
          ],
        ),
      ).animate().fadeIn().slideY(begin: 0.1),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isBoldValue = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(fontSize: 13, color: kTextGrey),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: kTextBlack,
            fontWeight: isBoldValue ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: CLIENT PROFILE DASHBOARD
// ---------------------------------------------------------------------------

class ClientProfileScreen extends StatelessWidget {
  final Client client;

  const ClientProfileScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Client Profile",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz, color: kTextBlack),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              // Profile Header
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: kPrimaryPurple.withValues(alpha: 0.3), width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 45,
                        backgroundImage: NetworkImage(client.imageUrl),
                      ),
                    ).animate().scale(curve: Curves.elasticOut),
                    const SizedBox(height: 12),
                    Text(
                      client.name,
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Lose Weight Program",
                      style: GoogleFonts.poppins(fontSize: 14, color: kTextGrey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Stats Grid
              Row(
                children: [
                  Expanded(child: _buildStatCard(FontAwesomeIcons.weightScale, "74 kg", "Weight")),
                  Expanded(child: _buildStatCard(FontAwesomeIcons.rulerVertical, "180 cm", "Height")),
                  Expanded(child: _buildStatCard(FontAwesomeIcons.calendarDay, "24 yr", "Age")),
                ],
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

              const SizedBox(height: 24),

              // Action Buttons (Navigation to other screens)
              _buildMenuButton(
                context,
                "Session Notes",
                "View history & performance",
                FontAwesomeIcons.noteSticky,
                Colors.orangeAccent,
                    () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SessionNotesScreen()),
                ),
              ),
              _buildMenuButton(
                context,
                "Test Results",
                "Check medical & fitness tests",
                FontAwesomeIcons.heartPulse,
                Colors.redAccent,
                    () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TestResultsScreen()),
                ),
              ),
              _buildMenuButton(
                context,
                "Workout Plan",
                "Current schedule: Week 4",
                FontAwesomeIcons.dumbbell,
                Colors.blueAccent,
                    () {},
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          FaIcon(icon, size: 20, color: kPrimaryPurple),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Color iconColor,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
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
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: FaIcon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: kTextGrey),
          ],
        ),
      ).animate().fadeIn().slideX(begin: 0.1),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: SESSION NOTES
// ---------------------------------------------------------------------------

class SessionNotesScreen extends StatelessWidget {
  const SessionNotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<SessionNote> notes = [
      SessionNote(
        day: "21",
        month: "Dec",
        year: "2025",
        title: "Performance Review",
        points: [
          "Adjusted calorie targets to match current intensity.",
          "Discussed digestive issues from late meals.",
          "Optimized meal timing for pre-workout energy."
        ],
      ),
      SessionNote(
        day: "13",
        month: "Dec",
        year: "2025",
        title: "Plateau Analysis",
        points: [
          "Analyzed body measurements for plateau indicators.",
          "Reduced sugar intake with healthy alternatives.",
          "Created a balanced hydration plan."
        ],
      ),
      SessionNote(
        day: "28",
        month: "Nov",
        year: "2025",
        title: "Consistency Check",
        points: [
          "Reviewed food logging consistency.",
          "Discussed weekend cheat meal impact."
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Session Notes",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return _TimelineNoteItem(
            note: notes[index],
            isLast: index == notes.length - 1,
            delay: index * 100,
          );
        },
      ),
    );
  }
}

class _TimelineNoteItem extends StatelessWidget {
  final SessionNote note;
  final bool isLast;
  final int delay;

  const _TimelineNoteItem({
    required this.note,
    required this.isLast,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline
          SizedBox(
            width: 50,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: kPrimaryPurple,
                    shape: BoxShape.circle,
                    border: Border.all(color: kPrimaryPurple.withValues(alpha: 0.3), width: 3),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: kPrimaryPurple.withValues(alpha: 0.2),
                    ),
                  ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date
                  SizedBox(
                    width: 45,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          note.day,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: kTextBlack,
                          ),
                        ),
                        Text(
                          note.month,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: kTextGrey,
                          ),
                        ),
                        Text(
                          note.year,
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: kTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Card
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: kCardWhite,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            note.title,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ...note.points.map((pt) => Padding(
                            padding: const EdgeInsets.only(bottom: 6.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 6.0),
                                  child: Container(
                                    width: 4,
                                    height: 4,
                                    decoration: const BoxDecoration(
                                      color: kPrimaryPurple,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    pt,
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: kTextGrey,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 4: TEST RESULTS
// ---------------------------------------------------------------------------

class TestResultsScreen extends StatelessWidget {
  const TestResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<TestResult> results = [
      TestResult(
        day: "21",
        month: "Dec",
        year: "2025",
        title: "Meal Timing",
        statusText: "Well Optimized",
        statusColor: Colors.green,
        description: "Improved meal timing consistency with better pre-workout energy.",
      ),
      TestResult(
        day: "13",
        month: "Dec",
        year: "2025",
        title: "Sugar Intake",
        statusText: "Moderate Intake",
        statusColor: Colors.amber,
        description: "Occasional sugar cravings reported. Healthier alternatives recommended.",
      ),
      TestResult(
        day: "06",
        month: "Dec",
        year: "2025",
        title: "Protein Evaluation",
        statusText: "Adequate",
        statusColor: Colors.green,
        description: "Protein intake matches training needs and supports recovery.",
      ),
      TestResult(
        day: "01",
        month: "Dec",
        year: "2025",
        title: "Diet Consistency",
        statusText: "Improvement Needed",
        statusColor: Colors.orange,
        description: "Inconsistent nutrition habits during weekends were identified.",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Test Results",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextBlack,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        itemCount: results.length,
        itemBuilder: (context, index) {
          return _TimelineResultItem(
            result: results[index],
            isLast: index == results.length - 1,
            delay: index * 100,
          );
        },
      ),
    );
  }
}

class _TimelineResultItem extends StatelessWidget {
  final TestResult result;
  final bool isLast;
  final int delay;

  const _TimelineResultItem({
    required this.result,
    required this.isLast,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline
          SizedBox(
            width: 50,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: kPrimaryPurple,
                    shape: BoxShape.circle,
                    border: Border.all(color: kPrimaryPurple.withValues(alpha: 0.3), width: 3),
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: kPrimaryPurple.withValues(alpha: 0.2),
                    ),
                  ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Date
                  SizedBox(
                    width: 45,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          result.day,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: kTextBlack,
                          ),
                        ),
                        Text(
                          result.month,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: kTextGrey,
                          ),
                        ),
                        Text(
                          result.year,
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: kTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Card
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: kCardWhite,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection:Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  result.title,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: kTextBlack,
                                  ),
                                ),
                                Text(
                                  result.statusText,
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: result.statusColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            result.description,
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: kTextGrey,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }
}