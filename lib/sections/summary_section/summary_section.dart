import 'package:flutter/material.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive font size based on width
        double fontSize = constraints.maxWidth * 0.05; // 5% of width
        fontSize = fontSize.clamp(18, 32); // min 18, max 32

        return SizedBox(
          width: double.infinity,
          child: Image.asset(
            "assets/images/summary.png",
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        );
      },
    );
  }
}
