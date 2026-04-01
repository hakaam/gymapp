import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Helper for requested opacity replacement
int _alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// ---------------------------------------------------------------------------
// CONSTANTS
// ---------------------------------------------------------------------------

const Color kPrimaryPurple = Color(0xFF7B61FF);
const Color kCardWhite = Colors.white;
const Color kTextBlack = Color(0xFF1E1E1E);
const Color kTextGrey = Colors.grey;
const Color kBackgroundLight = Color(0xFFFAFAFA);
const Color kSuccessGreen = Colors.green;
const Color kPendingAmber = Colors.amber;

// ---------------------------------------------------------------------------
// ENUMS
// ---------------------------------------------------------------------------

enum PaymentStatus { paid, pending }

// ---------------------------------------------------------------------------
// SCREEN 1: EARNINGS
// ---------------------------------------------------------------------------

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(),
        title: Text(
          "Earnings",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: kTextBlack,
            fontSize: 20,
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.2),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.bell, color: kTextBlack),
            onPressed: () {},
          ).animate().shake(delay: 1.seconds),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 3),
            Text(
                "Overview",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack)
            ).animate().fadeIn(delay: 100.ms),
            const SizedBox(height: 2),
            _buildOverviewGrid(),
            const SizedBox(height: 10),
            _buildSectionHeader(
                context,
                "Transaction History",
                    () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TransactionHistoryScreen())
                  );
                }
            ),
            const SizedBox(height: 3),
            const TransactionDetailCard(
              status: PaymentStatus.paid,
              amount: "\$100",
              date: "December 21, 2025",
              patientName: "Amir Maher",
              transactionId: "#10245",
            ).animate().fadeIn(delay: 400.ms).slideX(),
            const SizedBox(height: 4),
            _buildSectionHeader(
                context,
                "Pending Payments",
                    () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PendingPaymentsScreen())
                  );
                }
            ),
            const SizedBox(height: 8),
            const TransactionDetailCard(
              status: PaymentStatus.pending,
              amount: "\$120",
              date: "December 23, 2025",
              patientName: "Sarah Johnson",
              transactionId: "#10246",
            ).animate().fadeIn(delay: 500.ms).slideX(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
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
              'https://randomuser.me/api/portraits/men/11.jpg',
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Jonathan Smith",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: kTextBlack),
                ),
                Text(
                  "Fitness Trainer",
                  style: TextStyle(fontSize: 12, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kPrimaryPurple.withAlpha(_alphaFromOpacity(0.1)),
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
                  style: TextStyle(color: kPrimaryPurple, fontSize: 12, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
  }

  Widget _buildOverviewGrid() {
    return GridView.count(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 7,
      mainAxisSpacing: 7,
      childAspectRatio: 1.5,
      children: [
        _buildOverviewCard("Today's Payments", "\$250", kPrimaryPurple),
        _buildOverviewCard("This Week", "\$1,100", Colors.teal),
        _buildOverviewCard("This Month", "\$4,750", Colors.blue),
        _buildOverviewCard("Pending", "\$300", kPendingAmber),
      ],
    );
  }

  Widget _buildOverviewCard(String title, String value, Color accentColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.1))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.03)),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  height: 30,
                  width: 4,
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(fontSize: 11, color: kTextGrey, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kTextBlack),
            ),
          ],
        ),
      ),
    ).animate().scale(delay: 200.ms, duration: 400.ms);
  }

  Widget _buildSectionHeader(BuildContext context, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack)
          ),
          TextButton(
            onPressed: onTap,
            child: Text(
                "View All",
                style: TextStyle(color: kPrimaryPurple, fontWeight: FontWeight.w600)
            ),
          ),
        ],
      ).animate().fadeIn(),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 2: TRANSACTION HISTORY
// ---------------------------------------------------------------------------

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  final List<Map<String, dynamic>> transactions = [
    {"id": "#10245", "amount": "\$100", "date": "December 21, 2025", "patient": "Amir Maher", "status": PaymentStatus.paid},
    {"id": "#10244", "amount": "\$85", "date": "December 20, 2025", "patient": "Emily Chen", "status": PaymentStatus.paid},
    {"id": "#10243", "amount": "\$150", "date": "December 19, 2025", "patient": "Michael Brown", "status": PaymentStatus.paid},
    {"id": "#10242", "amount": "\$95", "date": "December 18, 2025", "patient": "Lisa Wong", "status": PaymentStatus.paid},
    {"id": "#10241", "amount": "\$120", "date": "December 17, 2025", "patient": "David Kim", "status": PaymentStatus.paid},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Transaction History",
          style: TextStyle(fontWeight: FontWeight.bold, color: kTextBlack, fontSize: 18),
        ).animate().fadeIn(duration: 500.ms),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final t = transactions[index];
          return TransactionDetailCard(
            status: t["status"] as PaymentStatus,
            amount: t["amount"] as String,
            date: t["date"] as String,
            patientName: t["patient"] as String,
            transactionId: t["id"] as String,
          ).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.1);
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// SCREEN 3: PENDING PAYMENTS
// ---------------------------------------------------------------------------

class PendingPaymentsScreen extends StatefulWidget {
  const PendingPaymentsScreen({super.key});

  @override
  State<PendingPaymentsScreen> createState() => _PendingPaymentsScreenState();
}

class _PendingPaymentsScreenState extends State<PendingPaymentsScreen> {
  final List<Map<String, dynamic>> pendingTransactions = [
    {"id": "#10246", "amount": "\$120", "date": "December 23, 2025", "patient": "Sarah Johnson", "status": PaymentStatus.pending},
    {"id": "#10247", "amount": "\$200", "date": "December 24, 2025", "patient": "James Wilson", "status": PaymentStatus.pending},
    {"id": "#10248", "amount": "\$75", "date": "December 25, 2025", "patient": "Maria Garcia", "status": PaymentStatus.pending},
    {"id": "#10249", "amount": "\$180", "date": "December 26, 2025", "patient": "Robert Taylor", "status": PaymentStatus.pending},
    {"id": "#10250", "amount": "\$95", "date": "December 27, 2025", "patient": "Patricia Martinez", "status": PaymentStatus.pending},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Pending Payments",
          style: TextStyle(fontWeight: FontWeight.bold, color: kTextBlack, fontSize: 18),
        ).animate().fadeIn(duration: 500.ms),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.clock, color: kPendingAmber),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Reminders sent to pending payments")),
              );
            },
          ).animate().scale(delay: 300.ms),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: pendingTransactions.length,
        itemBuilder: (context, index) {
          final t = pendingTransactions[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            child: TransactionDetailCard(
              status: t["status"] as PaymentStatus,
              amount: t["amount"] as String,
              date: t["date"] as String,
              patientName: t["patient"] as String,
              transactionId: t["id"] as String,
            ).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.1),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// REUSABLE COMPONENT: TRANSACTION DETAIL CARD
// ---------------------------------------------------------------------------

class TransactionDetailCard extends StatelessWidget {
  final PaymentStatus status;
  final String amount;
  final String date;
  final String patientName;
  final String transactionId;

  const TransactionDetailCard({
    super.key,
    required this.status,
    required this.amount,
    required this.date,
    required this.patientName,
    required this.transactionId,
  });

  @override
  Widget build(BuildContext context) {
    final isPaid = status == PaymentStatus.paid;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kTextGrey.withAlpha(_alphaFromOpacity(0.1))),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(_alphaFromOpacity(0.04)),
            blurRadius: 15,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: Column(
        children: [
          _buildInfoRow(FontAwesomeIcons.calendar, "Date", date, kTextGrey),
          const SizedBox(height: 10),
          _buildInfoRow(FontAwesomeIcons.circleDollarToSlot, "Amount", amount, kTextBlack),
          const SizedBox(height: 10),
          _buildInfoRow(
            FontAwesomeIcons.circleCheck,
            "Status",
            isPaid ? "Paid" : "Pending",
            isPaid ? kSuccessGreen : kPendingAmber,
          ),
          const SizedBox(height: 10),
          _buildInfoRow(FontAwesomeIcons.creditCard, "Payment Method", "Stripe (****3478)", kTextGrey),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSimpleLabel("Transaction ID", transactionId),
              _buildSimpleLabel("Patient", patientName),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Receipt downloaded for $transactionId"),
                    backgroundColor: isPaid ? kSuccessGreen : kPendingAmber,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryPurple,
                foregroundColor: kCardWhite,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              icon: const Icon(Icons.file_download_outlined),
              label: const Text("Download Receipt", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ).animate().shimmer(delay: 600.ms, duration: 1.seconds),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, Color valueColor) {
    return Row(
      children: [
        FaIcon(icon, size: 14, color: kTextGrey),
        const SizedBox(width: 10),
        Text(
            label,
            style: TextStyle(color: kTextGrey, fontSize: 13)
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: valueColor,
              fontSize: 14
          ),
        ),
      ],
    );
  }

  Widget _buildSimpleLabel(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            label,
            style: TextStyle(color: kTextGrey, fontSize: 11)
        ),
        Text(
            value,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: kTextBlack)
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// ADDITIONAL SCREEN: EARNINGS DETAIL (OPTIONAL - CAN BE ADDED)
// ---------------------------------------------------------------------------

class EarningsDetailScreen extends StatelessWidget {
  const EarningsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundLight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextBlack),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(),
        title: Text(
          "Earnings Details",
          style: TextStyle(fontWeight: FontWeight.bold, color: kTextBlack),
        ).animate().fadeIn(duration: 500.ms),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [kPrimaryPurple, kPrimaryPurple.withAlpha(_alphaFromOpacity(0.8))],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Total Balance",
                    style: TextStyle(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "\$12,450",
                    style: TextStyle(color: kCardWhite, fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildBalanceChip("This Month", "+ \$4,750"),
                      const SizedBox(width: 12),
                      _buildBalanceChip("Pending", "\$300"),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn().scale(),

            const SizedBox(height: 24),

            Text(
              "Recent Activity",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kTextBlack),
            ).animate().fadeIn(delay: 200.ms),

            const SizedBox(height: 12),

            ...List.generate(3, (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kCardWhite,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: kPrimaryPurple.withAlpha(_alphaFromOpacity(0.1)),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(FontAwesomeIcons.arrowTrendUp, color: kPrimaryPurple, size: 16),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Payment Received", style: TextStyle(fontWeight: FontWeight.bold, color: kTextBlack)),
                        Text("From: John Doe", style: TextStyle(fontSize: 12, color: kTextGrey)),
                      ],
                    ),
                  ),
                  Text("+\$85", style: TextStyle(fontWeight: FontWeight.bold, color: kSuccessGreen)),
                ],
              ),
            ).animate().fadeIn(delay: (300 + index * 100).ms).slideX()),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: kCardWhite.withAlpha(_alphaFromOpacity(0.2)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(color: kCardWhite.withAlpha(_alphaFromOpacity(0.8)), fontSize: 12),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(color: kCardWhite, fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}