// ---------------------------------------------------------------------------
// DATA MODEL: NOTIFICATION
// ---------------------------------------------------------------------------
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../dailyactivity/d.dart';
enum NotificationType { workout, alert, social, promo, achievement }

class AppNotification {
  final String id;
  final String title;
  final String message;
  final String time;
  final NotificationType type;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

// ---------------------------------------------------------------------------
// SCREEN: NOTIFICATIONS
// ---------------------------------------------------------------------------

class NotificationScreenqawa extends StatefulWidget {
  const NotificationScreenqawa({super.key});

  @override
  State<NotificationScreenqawa> createState() => _NotificationScreenqawaState();
}

class _NotificationScreenqawaState extends State<NotificationScreenqawa> {
  // Dummy Data
  final List<AppNotification> _notifications = [
    AppNotification(
      id: '1',
      title: 'Workout Reminder',
      message: 'Time for your Upper Body session! Don\'t miss out.',
      time: '10 min ago',
      type: NotificationType.workout,
      isRead: false,
    ),
    AppNotification(
      id: '2',
      title: 'New Badge Unlocked',
      message: 'Congratulations! You hit a 7-day streak.',
      time: '2 hours ago',
      type: NotificationType.achievement,
      isRead: false,
    ),
    AppNotification(
      id: '3',
      title: 'Session Confirmed',
      message: 'Booking with Coach Sarah is confirmed for 5:00 PM.',
      time: '5 hours ago',
      type: NotificationType.alert,
      isRead: true,
    ),
    AppNotification(
      id: '4',
      title: 'Alex liked your activity',
      message: 'Alex Thompson liked your Morning Run.',
      time: 'Yesterday',
      type: NotificationType.social,
      isRead: true,
    ),
    AppNotification(
      id: '5',
      title: '50% Off Protein Shakes',
      message: 'Grab your post-workout fuel at the gym bar.',
      time: 'Yesterday',
      type: NotificationType.promo,
      isRead: true,
    ),
  ];

  void _markAllAsRead() {
    setState(() {
      for (var n in _notifications) {
        n.isRead = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("All marked as read", style: GoogleFonts.poppins()),
        backgroundColor: Colors.black,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _deleteNotification(int index) {
    setState(() {
      _notifications.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Separate New vs Earlier for a modern look
    final newNotifications = _notifications.where((n) => !n.isRead).toList();
    final oldNotifications = _notifications.where((n) => n.isRead).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 16),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Text(
          "Notifications",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: _markAllAsRead,
            child: Text(
              "Read all",
              style: GoogleFonts.poppins(
                  color: kPrimaryOrange,
                  fontWeight: FontWeight.w600,
                  fontSize: 12
              ),
            ),
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? _buildEmptyState()
          : SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (newNotifications.isNotEmpty) ...[
              _SectionTitle(title: "New"),
              const SizedBox(height: 8),
              ...newNotifications.map((n) => _buildItem(n, _notifications.indexOf(n))),
              const SizedBox(height: 24),
            ],
            if (oldNotifications.isNotEmpty) ...[
              _SectionTitle(title: "Earlier"),
              const SizedBox(height: 8),
              ...oldNotifications.map((n) => _buildItem(n, _notifications.indexOf(n))),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: kPrimaryOrange.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.notifications_off_outlined, size: 40, color: kPrimaryOrange),
          ).animate().scale(),
          const SizedBox(height: 16),
          Text("No Notifications", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          Text("You're all caught up!", style: GoogleFonts.poppins(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildItem(AppNotification notification, int index) {
    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => _deleteNotification(index),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: notification.isRead ? Colors.white : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: notification.isRead
              ? null
              : Border.all(color: kPrimaryOrange.withValues(alpha: 0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIcon(notification.type),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        notification.time,
                        style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.message,
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Container(
                margin: const EdgeInsets.only(left: 8, top: 4),
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: kPrimaryOrange,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (100 * index).ms).slideX(begin: 0.1);
  }

  Widget _buildIcon(NotificationType type) {
    IconData icon;
    Color color;

    switch (type) {
      case NotificationType.workout:
        icon = FontAwesomeIcons.dumbbell;
        color = Colors.blueAccent;
        break;
      case NotificationType.alert:
        icon = FontAwesomeIcons.calendarCheck;
        color = Colors.green;
        break;
      case NotificationType.achievement:
        icon = FontAwesomeIcons.trophy;
        color = Colors.amber;
        break;
      case NotificationType.social:
        icon = FontAwesomeIcons.heart;
        color = Colors.pinkAccent;
        break;
      case NotificationType.promo:
        icon = FontAwesomeIcons.tag;
        color = Colors.purple;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: kDarkGrey,
        ),
      ),
    );
  }
}