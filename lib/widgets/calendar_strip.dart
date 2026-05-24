import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/calendar_provider.dart';
import 'package:provider/provider.dart';

class CalendarStrip extends StatelessWidget {
  const CalendarStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CalendarProvider>();
    final isWeekView = provider.view == CalendarView.week;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: isWeekView ? 100 : 350,
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      child: isWeekView ? _buildWeekView(context, provider) : _buildMonthView(context, provider),
    );
  }

  Widget _buildWeekView(BuildContext context, CalendarProvider provider) {
    final now = DateTime.now();
    // Simplified: show current week centered around today (or selected date)
    final baseDate = provider.selectedDate;
    final startOfWeek = baseDate.subtract(Duration(days: baseDate.weekday - 1));
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        final date = startOfWeek.add(Duration(days: index));
        final isSelected = date.year == provider.selectedDate.year &&
                           date.month == provider.selectedDate.month &&
                           date.day == provider.selectedDate.day;
        final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
        
        return GestureDetector(
          onTap: () => provider.selectDate(date),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                days[index],
                style: TextStyle(
                  color: isSelected ? Colors.white : AppTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12.0),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.cyanGlow : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${date.day}',
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildMonthView(BuildContext context, CalendarProvider provider) {
    // Determine the month and year from selectedDate
    final month = provider.selectedDate.month;
    final year = provider.selectedDate.year;
    final firstDayOfMonth = DateTime(year, month, 1);
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final startingWeekday = firstDayOfMonth.weekday; // 1 = Monday, 7 = Sunday
    
    final monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${monthNames[month - 1]} $year',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.calendar_view_week, color: Colors.white),
              onPressed: () {
                provider.toggleView();
              },
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
              .map((e) => Text(e, style: const TextStyle(color: AppTheme.textSecondary)))
              .toList(),
        ),
        const SizedBox(height: 16.0),
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.0,
            ),
            itemCount: 42, // 6 rows of 7 days to cover any month layout
            itemBuilder: (context, index) {
              final dayOffset = index - (startingWeekday - 1);
              if (dayOffset < 0 || dayOffset >= daysInMonth) {
                return const SizedBox.shrink();
              }
              final day = dayOffset + 1;
              final date = DateTime(year, month, day);
              
              final isSelected = date.year == provider.selectedDate.year &&
                                 date.month == provider.selectedDate.month &&
                                 date.day == provider.selectedDate.day;
              
              return GestureDetector(
                onTap: () => provider.selectDate(date),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.all(4.0),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.cyanGlow : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$day',
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
