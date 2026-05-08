import 'package:flutter/material.dart';

class CalendarEvent {
  final String title;
  final String? description;
  final DateTime startTime;
  final DateTime endTime;
  final Color color;
  final IconData? icon;

  const CalendarEvent({
    required this.title,
    this.description,
    required this.startTime,
    required this.endTime,
    required this.color,
    this.icon,
  });

  /// Duration in minutes
  int get durationMinutes => endTime.difference(startTime).inMinutes;

  /// Formatted time range string
  String get timeRange {
    String format(DateTime dt) =>
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    return '${format(startTime)} - ${format(endTime)}';
  }
}
