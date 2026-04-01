import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper for requested opacity replacement logic
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// CONSTANTS
// ---------------------------------------------------------------------------

const Color kPrimaryCoral = Color(0xFFFF7E55);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Colors.black87;
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum ResultCategory { bodyFat, totalMass, fatTissue, leanMass }
enum MeasurementUnit { kg, lb, percent }

// ---------------------------------------------------------------------------
// SCREEN 1: MY RESULTS DASHBOARD
// ---------------------------------------------------------------------------

class MyResultsScreen extends StatefulWidget {
  const MyResultsScreen({super.key});

  @override
  State<MyResultsScreen> createState() => MyResultsScreenState();
}

class MyResultsScreenState extends State<MyResultsScreen> {
  ResultCategory selectedCategory = ResultCategory.totalMass;
  List<Map<String, dynamic>> monthlyData = [
    {"month": "Jan", "value": 150},
    {"month": "Feb", "value": 135},
    {"month": "Mar", "value": 138},
    {"month": "Apr", "value": 132},
    {"month": "May", "value": 128},
    {"month": "Jun", "value": 128},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: BackButton(),
        title: Text(
          "My results",
          style: GoogleFonts.poppins(
            color: kTextBlack,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage("https://randomuser.me/api/portraits/women/44.jpg"),
            ).animate().scale(delay: 200.ms),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 1),
            _buildCategoryTabs(),
            const SizedBox(height: 2),
            _buildMainChartCard(),
            const SizedBox(height: 5),
            _buildRecentResultsHeader(),
            const SizedBox(height: 4),
            _buildRecentResultItem("July 12, 2023", "Health analysis", "78.5 kg", 0),
            _buildRecentResultItem("June 6, 2023", "Health analysis", "79.2 kg", 1),
            _buildRecentResultItem("May 18, 2023", "Health analysis", "80.1 kg", 2),
            const SizedBox(height: 20),
            _buildNavigationButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://randomuser.me/api/portraits/women/44.jpg',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sarah Johnson",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
                Text(
                  "Member since Jan 2023",
                  style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kPrimaryCoral.withAlpha(_alphaFromOpacity(0.1)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                ),
                const SizedBox(width: 6),
                Text(
                  "Active",
                  style: GoogleFonts.poppins(color: kPrimaryCoral, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildCategoryTabs() {
    final List<Map<String, dynamic>> tabs = [
      {"title": "Body Fat", "category": ResultCategory.bodyFat},
      {"title": "Total Mass", "category": ResultCategory.totalMass},
      {"title": "Fat Tissue", "category": ResultCategory.fatTissue},
      {"title": "Lean Mass", "category": ResultCategory.leanMass},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        itemBuilder: (context, index) {
          return _buildTab(tabs[index]["title"], tabs[index]["category"]);
        },
      ),
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildTab(String title, ResultCategory category) {
    bool isSelected = selectedCategory == category;
    return GestureDetector(
      onTap: () => setState(() => selectedCategory = category),
      child: Container(
        margin: const EdgeInsets.only(right: 12, bottom: 5, top: 5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryCoral : kCardWhite,
          borderRadius: BorderRadius.circular(20),
          border: isSelected ? null : Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.2))),
          boxShadow: isSelected ? [
            BoxShadow(
              color: kPrimaryCoral.withAlpha(_alphaFromOpacity(0.3)),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ] : [],
        ),
        child: Text(
          title,
          style: GoogleFonts.poppins(
            color: isSelected ? kCardWhite : kTextBlack,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildMainChartCard() {
    double currentValue = selectedCategory == ResultCategory.totalMass ? 78.5 :
    selectedCategory == ResultCategory.bodyFat ? 18.5 :
    selectedCategory == ResultCategory.fatTissue ? 22.3 : 56.2;

    String unit = selectedCategory == ResultCategory.bodyFat ? "%" : "kg";
    double change = selectedCategory == ResultCategory.totalMass ? -2.3 :
    selectedCategory == ResultCategory.bodyFat ? -1.2 :
    selectedCategory == ResultCategory.fatTissue ? -1.8 : 0.5;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.05)),
            blurRadius: 15,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _getCategoryTitle(),
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kTextBlack,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            "$currentValue$unit",
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: kPrimaryCoral,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: change < 0 ? Colors.green.withAlpha(_alphaFromOpacity(0.1)) : Colors.red.withAlpha(_alphaFromOpacity(0.1)),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  change < 0 ? Icons.trending_down : Icons.trending_up,
                                  size: 14,
                                  color: change < 0 ? Colors.green : Colors.red,
                                ),
                                const SizedBox(width: 2),
                                Text(
                                  "${change.abs().toStringAsFixed(1)}$unit",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: change < 0 ? Colors.green : Colors.red,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: kPrimaryCoral.withAlpha(_alphaFromOpacity(0.1)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Learn more",
                        style: GoogleFonts.poppins(
                          color: kPrimaryCoral,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 200,
            child: _buildBarChart(),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1);
  }

  String _getCategoryTitle() {
    switch (selectedCategory) {
      case ResultCategory.bodyFat:
        return "Body Fat";
      case ResultCategory.totalMass:
        return "Total Mass";
      case ResultCategory.fatTissue:
        return "Fat Tissue";
      case ResultCategory.leanMass:
        return "Lean Mass";
    }
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        maxY: 160,
        minY: 100,
        gridData: FlGridData(
          show: true,
          drawHorizontalLine: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
            strokeWidth: 1,
            dashArray: [5, 5],
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                if (value % 20 == 0) {
                  return Text(
                    value.toInt().toString(),
                    style: GoogleFonts.poppins(color: kTextGrey, fontSize: 11),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() < monthlyData.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      monthlyData[value.toInt()]["month"],
                      style: GoogleFonts.poppins(color: kTextGrey, fontSize: 11),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(monthlyData.length, (index) {
          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: monthlyData[index]["value"].toDouble(),
                gradient: LinearGradient(
                  colors: [kPrimaryCoral.withAlpha(150), kPrimaryCoral],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
                width: 22,
                borderRadius: BorderRadius.circular(8),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildRecentResultsHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Recent results",
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: kTextBlack,
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AllResultsScreen()),
              );
            },
            child: Text(
              "View all",
              style: GoogleFonts.poppins(
                color: kPrimaryCoral,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms);
  }

  Widget _buildRecentResultItem(String date, String title, String value, int index) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ResultDetailScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(_alphaFromOpacity(0.02)),
              blurRadius: 10,
            )
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: kPrimaryCoral.withAlpha(_alphaFromOpacity(0.1)),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: FaIcon(
                  index == 0 ? FontAwesomeIcons.fileLines :
                  index == 1 ? FontAwesomeIcons.chartLine :
                  FontAwesomeIcons.chartPie,
                  color: kPrimaryCoral,
                  size: 24,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: GoogleFonts.poppins(
                      color: kTextGrey,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kTextBlack,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryCoral,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: index == 0 ? Colors.green.withAlpha(_alphaFromOpacity(0.1)) : Colors.orange.withAlpha(_alphaFromOpacity(0.1)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    index == 0 ? "Improved" : "Stable",
                    style: GoogleFonts.poppins(
                      fontSize: 9,
                      color: index == 0 ? Colors.green : Colors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (600 + (index * 100)).ms).slideX(begin: 0.1);
  }

  Widget _buildNavigationButtons(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AllResultsScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryCoral,
                foregroundColor: kCardWhite,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "All Results",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ResultDetailScreen()),
                );
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: kPrimaryCoral,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: kPrimaryCoral, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Details",
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 800.ms, duration: 400.ms);
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: ALL RESULTS SCREEN
// ---------------------------------------------------------------------------

class AllResultsScreen extends StatefulWidget {
  const AllResultsScreen({super.key});

  @override
  State<AllResultsScreen> createState() => _AllResultsScreenState();
}

class _AllResultsScreenState extends State<AllResultsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "All Results",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: kTextBlack),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildYearSelector(),
            const SizedBox(height: 20),
            _buildResultsTimeline(),
          ],
        ),
      ),
    );
  }

  Widget _buildYearSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _buildYearTab("2023", true),
          _buildYearTab("2022", false),
          _buildYearTab("2021", false),
        ],
      ),
    );
  }

  Widget _buildYearTab(String year, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? kPrimaryCoral : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            year,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: isSelected ? kCardWhite : kTextBlack,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultsTimeline() {
    final List<Map<String, dynamic>> results = [
      {"date": "July 12, 2023", "title": "Monthly Check-in", "value": "78.5 kg", "change": -2.3},
      {"date": "June 6, 2023", "title": "Monthly Check-in", "value": "80.8 kg", "change": -1.5},
      {"date": "May 18, 2023", "title": "Monthly Check-in", "value": "82.3 kg", "change": -0.8},
      {"date": "April 3, 2023", "title": "Monthly Check-in", "value": "83.1 kg", "change": 0.2},
      {"date": "March 15, 2023", "title": "Initial Assessment", "value": "82.9 kg", "change": 0},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: results.length,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCardWhite,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: index == 0 ? kPrimaryCoral.withAlpha(_alphaFromOpacity(0.1)) : kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: FaIcon(
                    index == 0 ? FontAwesomeIcons.trophy : FontAwesomeIcons.calendar,
                    size: 18,
                    color: index == 0 ? kPrimaryCoral : kTextGrey,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      results[index]["date"],
                      style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
                    ),
                    Text(
                      results[index]["title"],
                      style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    results[index]["value"],
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
                  ),
                  if (results[index]["change"] != 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: results[index]["change"] < 0 ? Colors.green.withAlpha(_alphaFromOpacity(0.1)) : Colors.red.withAlpha(_alphaFromOpacity(0.1)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        results[index]["change"] < 0 ? "↓ ${results[index]["change"].abs()} kg" : "↑ ${results[index]["change"]} kg",
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: results[index]["change"] < 0 ? Colors.green : Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(delay: (index * 100).ms).slideX(begin: 0.1);
      },
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: RESULT DETAIL SCREEN
// ---------------------------------------------------------------------------

class ResultDetailScreen extends StatefulWidget {
  const ResultDetailScreen({super.key});

  @override
  State<ResultDetailScreen> createState() => _ResultDetailScreenState();
}

class _ResultDetailScreenState extends State<ResultDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Result Details",
          style: GoogleFonts.poppins(color: kTextBlack, fontWeight: FontWeight.bold, fontSize: 18),
        ).animate().fadeIn(delay: 200.ms),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: kTextBlack),
            onPressed: () {},
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            _buildResultHeader(),
            const SizedBox(height: 20),
            _buildMetricsGrid(),
            const SizedBox(height: 24),
            _buildComparisonChart(),
            const SizedBox(height: 24),
            _buildRecommendations(),
          ],
        ),
      ),
    );
  }

  Widget _buildResultHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [kPrimaryCoral, kPrimaryCoral.withAlpha(_alphaFromOpacity(0.8))],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "July 12, 2023",
                    style: GoogleFonts.poppins(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Monthly Check-in",
                    style: GoogleFonts.poppins(color: kCardWhite, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.emoji_events, color: kCardWhite, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _headerStat("Weight", "78.5 kg", "↓ 2.3 kg"),
              _headerStat("Body Fat", "18.5%", "↓ 1.2%"),
              _headerStat("BMI", "23.4", "Normal"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).scale();
  }

  Widget _headerStat(String label, String value, String change) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.poppins(color: kCardWhite, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Container(
          margin: const EdgeInsets.only(top: 2),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            change,
            style: GoogleFonts.poppins(color: kCardWhite, fontSize: 9, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricsGrid() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Body Composition",
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 16),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            children: [
              _metricItem("Total Mass", "78.5 kg", "↓ 2.3"),
              _metricItem("Body Fat", "18.5%", "↓ 1.2"),
              _metricItem("Fat Tissue", "22.3 kg", "↓ 1.8"),
              _metricItem("Lean Mass", "56.2 kg", "↑ 0.5"),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 200.ms);
  }

  Widget _metricItem(String label, String value, String change) {
    bool isPositive = change.contains("↑");
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(fontSize: 12, color: kTextGrey),
          ),
          Row(
            children: [
              Text(
                value,
                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: isPositive ? Colors.green.withAlpha(_alphaFromOpacity(0.1)) : Colors.green.withAlpha(_alphaFromOpacity(0.1)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  change,
                  style: GoogleFonts.poppins(
                    fontSize: 8,
                    color: isPositive ? Colors.green : Colors.green,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonChart() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "6-Month Progress",
            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: kTextGrey.withAlpha(_alphaFromOpacity(0.1)),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
                        if (value.toInt() < months.length) {
                          return Text(
                            months[value.toInt()],
                            style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                          );
                        }
                        return const Text('');
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toInt()}',
                          style: GoogleFonts.poppins(fontSize: 10, color: kTextGrey),
                        );
                      },
                      interval: 5,
                    ),
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 82),
                      FlSpot(1, 81),
                      FlSpot(2, 80.5),
                      FlSpot(3, 79.8),
                      FlSpot(4, 79),
                      FlSpot(5, 78.5),
                    ],
                    isCurved: true,
                    color: kPrimaryCoral,
                    barWidth: 3,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                        radius: 4,
                        color: kCardWhite,
                        strokeWidth: 2,
                        strokeColor: kPrimaryCoral,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          kPrimaryCoral.withAlpha(_alphaFromOpacity(0.3)),
                          kPrimaryCoral.withAlpha(_alphaFromOpacity(0.0)),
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
    ).animate().fadeIn(delay: 300.ms);
  }

  Widget _buildRecommendations() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kPrimaryCoral.withAlpha(_alphaFromOpacity(0.1)),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline, color: kPrimaryCoral),
              const SizedBox(width: 8),
              Text(
                "Recommendations",
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _recommendationItem("Increase protein intake to 120g/day"),
          _recommendationItem("Add 2 strength training sessions per week"),
          _recommendationItem("Drink at least 2.5L water daily"),
        ],
      ),
    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _recommendationItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: kPrimaryCoral, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(fontSize: 13, color: kTextBlack),
            ),
          ),
        ],
      ),
    );
  }
}