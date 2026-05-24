import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/providers/calendar_provider.dart';
import '../core/theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/calendar_strip.dart';
import '../widgets/task_card.dart';
import '../widgets/loading_card.dart';
import '../widgets/gradient_button.dart';
import '../widgets/prompt_panel.dart';
import 'meeting/scheduled_meeting_screen.dart';
import 'add_event/add_event_screen.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CalendarProvider>();
    final mode = provider.mode;

    return Scaffold(
      body: Container(
        decoration: AppTheme.cinematicBackground,
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  const AppHeader(),
                  const CalendarStrip(),
                  Expanded(
                    child: _buildTaskList(context, provider),
                  ),
                ],
              ),
              
              // Floating Action Button or Optimize CTA
              if (mode == CalendarMode.normal)
                Positioned(
                  bottom: 32.0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GradientButton(
                      text: 'Optimize my day',
                      icon: Icons.auto_awesome,
                      onPressed: () {
                        provider.simulateLoading();
                        Future.delayed(const Duration(seconds: 2), () {
                          provider.goToOptimizationResult();
                        });
                      },
                    ).animate().fade().slideY(begin: 1.0, end: 0.0),
                  ),
                ),

              // Optimization Result Screen 'Approve' button
              if (mode == CalendarMode.optimizationResult)
                Positioned(
                  bottom: 32.0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GradientButton(
                      text: 'Approve',
                      icon: Icons.check,
                      onPressed: () {
                        provider.confirmOptimization();
                      },
                    ).animate().fade().slideY(begin: 1.0, end: 0.0),
                  ),
                ),

              // Prompt Input or Submitted Panel
              if (mode == CalendarMode.promptInput || 
                  mode == CalendarMode.promptSubmitted || 
                  mode == CalendarMode.processing)
                Positioned(
                  bottom: 32.0,
                  left: 0,
                  right: 0,
                  child: const PromptPanel().animate().fade().slideY(begin: 1.0, end: 0.0),
                ),
                
              // Floating Plus Button
              if (mode == CalendarMode.normal)
                Positioned(
                  bottom: 32.0,
                  right: 24.0,
                  child: FloatingActionButton(
                    backgroundColor: AppTheme.cyanGlow,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AddEventScreen()),
                      );
                    },
                    child: const Icon(Icons.add, color: Colors.black),
                  ).animate().scale(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskList(BuildContext context, CalendarProvider provider) {
    if (provider.mode == CalendarMode.loading) {
      return ListView.builder(
        itemCount: 4,
        itemBuilder: (context, index) => const LoadingCard(),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 100.0), // Space for floating buttons
      itemCount: provider.tasks.length,
      itemBuilder: (context, index) {
        final task = provider.tasks[index];
        
        if (provider.mode == CalendarMode.optimizationResult) {
          return Dismissible(
            key: Key(task.id),
            direction: DismissDirection.startToEnd,
            background: Container(
              margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(16.0),
              ),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 24.0),
              child: const Icon(Icons.delete_outline, color: Colors.white, size: 32.0),
            ),
            onDismissed: (direction) {
              provider.removeTask(task.id);
            },
            child: TaskCard(
              task: task,
              onTap: () {},
            ),
          ).animate().fadeIn(delay: Duration(milliseconds: index * 100)).slideX();
        }

        return TaskCard(
          key: ValueKey(task.id),
          task: task,
          onTap: () {
            if (provider.mode == CalendarMode.normal) {
              provider.selectTask(task.id);
            } else if (provider.mode == CalendarMode.promptSelected && task.isSelected) {
              provider.setMode(CalendarMode.promptInput);
            } else {
              provider.unselectAll();
            }
          },
          onActionTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ScheduledMeetingScreen(task: task)),
            );
          },
        ).animate(key: ValueKey('anim_${task.id}')).fadeIn(delay: Duration(milliseconds: index * 50)).slideY(begin: 0.2, end: 0);
      },
    );
  }
}
