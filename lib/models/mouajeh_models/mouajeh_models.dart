import 'package:flutter/material.dart';

enum AttendanceStatus { present, absent }

class Student {
  Student({
    required this.name,
    required this.id,
    required this.emoji,
    required this.avatarColor,
    required this.status,
  });

  final String name;
  final String id;
  final String emoji;
  final Color avatarColor;
  AttendanceStatus status;
}

class StaffMember {
  StaffMember({
    required this.name,
    required this.badgeText,
    required this.roleKey,
    required this.emoji,
    required this.avatarColor,
    required this.badgeColor,
    required this.status,
  });

  final String name;
  final String badgeText;
  final String roleKey;
  final String emoji;
  final Color avatarColor;
  final Color badgeColor;
  AttendanceStatus status;
}
