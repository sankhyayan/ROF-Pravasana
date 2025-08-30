import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData appTheme() {
  const seed = Color(0xff102f29); // primary blue
  final scheme = ColorScheme.fromSeed(seedColor: seed);
  return ThemeData(
    colorScheme: scheme,
    textTheme: GoogleFonts.interTextTheme(),
    useMaterial3: true,
  );
}



