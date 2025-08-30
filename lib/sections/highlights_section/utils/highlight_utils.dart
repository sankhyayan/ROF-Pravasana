import 'package:flutter/material.dart';

class HighlightUtils {
  static IconData getIcon(String highlight) {
    final text = highlight.toLowerCase();
    if (text.contains('3 bhk')) return Icons.diamond;
    if (text.contains('sector 88a') || text.contains('dwarka')) return Icons.location_on;
    if (text.contains('premium') || text.contains('wellness')) return Icons.spa;
    if (text.contains('italian') || text.contains('modular')) return Icons.king_bed;
    if (text.contains('secure') || text.contains('surveillance')) return Icons.security;
    if (text.contains('designed') || text.contains('trusted')) return Icons.architecture;
    return Icons.star;
  }

  static String getBGImage(String highlight) {
    final text = highlight.toLowerCase();
    if (text.contains('3 bhk')) return "assets/images/3BHK.png";
    if (text.contains('sector 88a') || text.contains('dwarka')) return "assets/images/dwarka.png";
    if (text.contains('premium') || text.contains('wellness')) return "assets/images/wellness.png";
    if (text.contains('italian') || text.contains('modular')) return "assets/images/italian.png";
    if (text.contains('secure') || text.contains('surveillance')) return "assets/images/secure.png";
    if (text.contains('designed') || text.contains('trusted')) return "assets/images/designed_by.png";
    return "";
  }
}
