import 'package:flutter/material.dart';

class DonationProgram {
  final String id;
  final String title;
  final String description;
  final String masjid;
  final double targetDana;
  final double danaTerkumpul;
  final double progress;
  final String imageUrl;
  final List<String> badges;
  final Color bgColor;

  const DonationProgram({
    required this.id,
    required this.title,
    required this.description,
    required this.masjid,
    required this.targetDana,
    required this.danaTerkumpul,
    required this.progress,
    required this.imageUrl,
    this.badges = const [],
    this.bgColor = const Color(0xFF1A1A1A),
  });
}
