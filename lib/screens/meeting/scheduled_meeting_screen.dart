import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/glass_container.dart';
import '../../widgets/gradient_button.dart';
import '../../models/task_model.dart';
import 'package:provider/provider.dart';
import '../../core/providers/calendar_provider.dart';

class ScheduledMeetingScreen extends StatelessWidget {
  final TaskModel task;

  const ScheduledMeetingScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: AppTheme.cinematicBackground,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Meeting Details',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance for back button
                  ],
                ),
              ).animate().fade().slideY(begin: -0.2, end: 0),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlassContainer(
                        borderRadius: 24.0,
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  task.time,
                                  style: const TextStyle(
                                    color: AppTheme.cyanGlow,
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
                                  decoration: BoxDecoration(
                                    color: AppTheme.purpleGlow.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: const Text(
                                    '1h 30m',
                                    style: TextStyle(
                                      color: AppTheme.purpleGlow,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16.0),
                            Text(
                              task.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            Text(
                              task.subtitle,
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 16.0,
                              ),
                            ),
                            const SizedBox(height: 24.0),
                            const Text(
                              'Description',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            Text(
                              'Discuss project milestones, review the latest UI designs, and plan the backend architecture for the next sprint.',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 14.0,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fade().slideY(begin: 0.2, end: 0, delay: 100.ms),

                      const SizedBox(height: 24.0),

                      // Members
                      const Text(
                        'Members',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fade(delay: 200.ms),
                      const SizedBox(height: 12.0),
                      Row(
                        children: [
                          for (int i = 0; i < 4; i++)
                            Align(
                              widthFactor: 0.7,
                              child: CircleAvatar(
                                radius: 24,
                                backgroundColor: AppTheme.cardDarkColor,
                                backgroundImage: NetworkImage('https://i.pravatar.cc/100?img=${i + 10}'),
                              ),
                            ),
                          Align(
                            widthFactor: 0.7,
                            child: CircleAvatar(
                              radius: 24,
                              backgroundColor: AppTheme.blueGlow.withOpacity(0.2),
                              child: const Text('+3', style: TextStyle(color: AppTheme.cyanGlow, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ).animate().fade(delay: 250.ms).slideX(),

                      const SizedBox(height: 24.0),

                      // Venue & Link
                      GlassContainer(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                color: AppTheme.cyanGlow.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: const Icon(Icons.videocam_rounded, color: AppTheme.cyanGlow),
                            ),
                            const SizedBox(width: 16.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Google Meet',
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16.0),
                                  ),
                                  Text(
                                    'meet.google.com/abc-defg-hij',
                                    style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 14.0),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.copy, color: AppTheme.cyanGlow, size: 20),
                          ],
                        ),
                      ).animate().fade(delay: 300.ms).slideY(),

                      const SizedBox(height: 48.0),

                      // Accept / Decline
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                _showDeclineDialog(context);
                              },
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.white24),
                                padding: const EdgeInsets.symmetric(vertical: 16.0),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)),
                              ),
                              child: const Text('Decline', style: TextStyle(color: Colors.white, fontSize: 16.0)),
                            ),
                          ),
                          const SizedBox(width: 16.0),
                          Expanded(
                            child: GradientButton(
                              text: 'Accept',
                              onPressed: () {
                                context.read<CalendarProvider>().acceptTask(task.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Meeting accepted.'),
                                    backgroundColor: AppTheme.cyanGlow,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ],
                      ).animate().fade(delay: 400.ms).slideY(begin: 0.5, end: 0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeclineDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardDarkColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
        title: const Text('Decline Meeting?', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to decline this meeting?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () {
              context.read<CalendarProvider>().declineTask(task.id);
              Navigator.pop(ctx); // Close dialog
              Navigator.pop(context); // Go back to calendar
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Meeting declined.'),
                  backgroundColor: Colors.redAccent,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Decline', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
