import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class MiniCalendar extends StatelessWidget {
  final DateTime currentMonth;
  final DateTime selectedDate;
  final DateTime today;
  final Set<int> daysWithEvents;

  const MiniCalendar({
    super.key,
    required this.currentMonth,
    required this.selectedDate,
    required this.today,
    required this.daysWithEvents,
  });

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final startWeekday = firstDayOfMonth.weekday;
    final daysInMonth = DateTime(currentMonth.year, currentMonth.month + 1, 0).day;
    final dayLabels = ['Lu', 'Ma', 'Mi', 'Ju', 'Vi', 'Sa', 'Do'];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassMorphism,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: dayLabels
                .map(
                  (d) => SizedBox(
                    width: 32,
                    child: Center(
                      child: Text(
                        d,
                        style: GoogleFonts.poppins(
                          color: AppTheme.textMuted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          ...List.generate(_weekCount(startWeekday, daysInMonth), (weekIndex) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(7, (dayIndex) {
                  final cellIndex = weekIndex * 7 + dayIndex;
                  final dayNum = cellIndex - (startWeekday - 1) + 1;

                  if (dayNum < 1 || dayNum > daysInMonth) {
                    return const SizedBox(width: 32, height: 32);
                  }

                  final date = DateTime(currentMonth.year, currentMonth.month, dayNum);
                  final isSelected = _isSameDay(date, selectedDate);
                  final isToday = _isSameDay(date, today);
                  final hasEvent = daysWithEvents.contains(dayNum);

                  return Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [AppTheme.accentSecondary, AppTheme.accent],
                            )
                          : null,
                      border: isToday && !isSelected
                          ? Border.all(color: AppTheme.accentSecondary, width: 1)
                          : null,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          '$dayNum',
                          style: GoogleFonts.poppins(
                            color: isSelected ? Colors.white : AppTheme.textPrimary,
                            fontSize: 13,
                            fontWeight: isSelected || isToday ? FontWeight.w700 : FontWeight.w400,
                          ),
                        ),
                        if (hasEvent && !isSelected)
                          Positioned(
                            bottom: 4,
                            child: Container(
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                color: AppTheme.accent,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }),
              ),
            );
          }),
        ],
      ),
    );
  }

  int _weekCount(int startWeekday, int daysInMonth) {
    return ((startWeekday - 1 + daysInMonth) / 7).ceil();
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
