import 'package:flutter/material.dart';

class AmenitiesSection extends StatelessWidget {
  const AmenitiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive font size based on available width
        double fontSize = constraints.maxWidth * 0.05; // 5% of width
        fontSize = fontSize.clamp(18, 40); // keep between 18–32

        return SizedBox(
          width: double.infinity,
          child: Image.asset(
            "assets/images/amenities.png",
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        );
      },
    );
  }
}
