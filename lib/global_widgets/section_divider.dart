import 'package:flutter/material.dart';

class SectionDivider extends StatelessWidget {
  final double height;
  final Color color;

  const SectionDivider({
    super.key,
    this.height = 1.0,
    this.color = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      color: color,
    );
  }
}