import 'package:flutter/material.dart';
import '../models/event_model.dart';

/// Returns a list of sample events for a given week starting on [weekStart] (Monday).
List<CalendarEvent> getSampleEvents(DateTime weekStart) {
  final mon = weekStart;
  final tue = mon.add(const Duration(days: 1));
  final wed = mon.add(const Duration(days: 2));
  final thu = mon.add(const Duration(days: 3));
  final fri = mon.add(const Duration(days: 4));
  final sat = mon.add(const Duration(days: 5));
  final sun = mon.add(const Duration(days: 6));

  return [
    // Monday
    CalendarEvent(
      title: 'Reunión de Coordinación',
      description: 'Revisión de avances del sprint',
      startTime: DateTime(mon.year, mon.month, mon.day, 8, 0),
      endTime: DateTime(mon.year, mon.month, mon.day, 9, 0),
      color: const Color(0xFF7C4DFF),
      icon: Icons.groups,
    ),
    CalendarEvent(
      title: 'Daily Proyecto Smart',
      description: 'Standup diario',
      startTime: DateTime(mon.year, mon.month, mon.day, 9, 0),
      endTime: DateTime(mon.year, mon.month, mon.day, 9, 30),
      color: const Color(0xFF448AFF),
      icon: Icons.rocket_launch,
    ),
    CalendarEvent(
      title: 'Revisión BO360',
      description: 'Revisión de métricas',
      startTime: DateTime(mon.year, mon.month, mon.day, 9, 30),
      endTime: DateTime(mon.year, mon.month, mon.day, 10, 30),
      color: const Color(0xFF66BB6A),
      icon: Icons.bar_chart,
    ),
    CalendarEvent(
      title: 'WIC - Reunión de Estatus',
      startTime: DateTime(mon.year, mon.month, mon.day, 14, 0),
      endTime: DateTime(mon.year, mon.month, mon.day, 15, 0),
      color: const Color(0xFFEF5350),
      icon: Icons.assessment,
    ),

    // Tuesday
    CalendarEvent(
      title: 'Daily Proyecto Smart',
      startTime: DateTime(tue.year, tue.month, tue.day, 9, 0),
      endTime: DateTime(tue.year, tue.month, tue.day, 9, 30),
      color: const Color(0xFF448AFF),
      icon: Icons.rocket_launch,
    ),
    CalendarEvent(
      title: 'Evaluación Alimentaria',
      description: 'Revisión de requerimientos',
      startTime: DateTime(tue.year, tue.month, tue.day, 11, 0),
      endTime: DateTime(tue.year, tue.month, tue.day, 12, 0),
      color: const Color(0xFFFF7043),
      icon: Icons.restaurant,
    ),
    CalendarEvent(
      title: 'AAA Daily → Avances',
      startTime: DateTime(tue.year, tue.month, tue.day, 11, 30),
      endTime: DateTime(tue.year, tue.month, tue.day, 12, 0),
      color: const Color(0xFF26C6DA),
      icon: Icons.trending_up,
    ),

    // Wednesday
    CalendarEvent(
      title: 'Daily Proyecto Smart',
      startTime: DateTime(wed.year, wed.month, wed.day, 9, 0),
      endTime: DateTime(wed.year, wed.month, wed.day, 9, 30),
      color: const Color(0xFF448AFF),
      icon: Icons.rocket_launch,
    ),
    CalendarEvent(
      title: 'Revisión de Arquitectura',
      description: 'Unión Sistemas ERP',
      startTime: DateTime(wed.year, wed.month, wed.day, 15, 0),
      endTime: DateTime(wed.year, wed.month, wed.day, 16, 0),
      color: const Color(0xFFAB47BC),
      icon: Icons.architecture,
    ),
    CalendarEvent(
      title: 'Evaluación Alimentaria',
      startTime: DateTime(wed.year, wed.month, wed.day, 11, 0),
      endTime: DateTime(wed.year, wed.month, wed.day, 12, 0),
      color: const Color(0xFFFF7043),
      icon: Icons.restaurant,
    ),

    // Thursday
    CalendarEvent(
      title: 'Daily Proyecto Smart',
      startTime: DateTime(thu.year, thu.month, thu.day, 9, 0),
      endTime: DateTime(thu.year, thu.month, thu.day, 9, 30),
      color: const Color(0xFF448AFF),
      icon: Icons.rocket_launch,
    ),
    CalendarEvent(
      title: 'WIC Daily WIC050',
      description: 'Seguimiento del proyecto',
      startTime: DateTime(thu.year, thu.month, thu.day, 14, 30),
      endTime: DateTime(thu.year, thu.month, thu.day, 15, 30),
      color: const Color(0xFFEF5350),
      icon: Icons.track_changes,
    ),
    CalendarEvent(
      title: 'AAA Daily → Avances',
      startTime: DateTime(thu.year, thu.month, thu.day, 11, 0),
      endTime: DateTime(thu.year, thu.month, thu.day, 11, 30),
      color: const Color(0xFF26C6DA),
      icon: Icons.trending_up,
    ),

    // Friday
    CalendarEvent(
      title: 'Daily Proyecto Smart',
      startTime: DateTime(fri.year, fri.month, fri.day, 9, 0),
      endTime: DateTime(fri.year, fri.month, fri.day, 9, 30),
      color: const Color(0xFF448AFF),
      icon: Icons.rocket_launch,
    ),
    CalendarEvent(
      title: 'Reunión Interna de Gerencia',
      description: 'luis.torrejon@gmail.com',
      startTime: DateTime(fri.year, fri.month, fri.day, 12, 0),
      endTime: DateTime(fri.year, fri.month, fri.day, 13, 0),
      color: const Color(0xFFFFCA28),
      icon: Icons.business,
    ),
    CalendarEvent(
      title: 'Apps Móviles Multiplataforma',
      description: 'LAB - Tecsup',
      startTime: DateTime(fri.year, fri.month, fri.day, 14, 30),
      endTime: DateTime(fri.year, fri.month, fri.day, 16, 0),
      color: const Color(0xFF7C4DFF),
      icon: Icons.phone_android,
    ),

    // Saturday
    CalendarEvent(
      title: 'Desarrollo App Empresarial',
      description: 'Aplicaciones Avanzadas',
      startTime: DateTime(sat.year, sat.month, sat.day, 9, 0),
      endTime: DateTime(sat.year, sat.month, sat.day, 11, 0),
      color: const Color(0xFF66BB6A),
      icon: Icons.code,
    ),
    CalendarEvent(
      title: 'Revisión BO360 Micro',
      startTime: DateTime(sat.year, sat.month, sat.day, 10, 0),
      endTime: DateTime(sat.year, sat.month, sat.day, 11, 0),
      color: const Color(0xFF66BB6A),
      icon: Icons.bar_chart,
    ),

    // Sunday
    CalendarEvent(
      title: 'Planificación Semanal',
      description: 'Preparar la próxima semana',
      startTime: DateTime(sun.year, sun.month, sun.day, 10, 0),
      endTime: DateTime(sun.year, sun.month, sun.day, 11, 0),
      color: const Color(0xFFAB47BC),
      icon: Icons.event_note,
    ),
  ];
}
