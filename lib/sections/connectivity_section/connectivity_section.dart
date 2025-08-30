import 'package:flutter/material.dart';

class ConnectivitySection extends StatelessWidget {
  const ConnectivitySection({
    super.key,
  });

 @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Inside LayoutBuilder
        double headerFontSize = constraints.maxWidth * 0.05;
        headerFontSize = headerFontSize.clamp(18, 32); 
        
        // Add this line for responsive letter spacing
        double width = MediaQuery.sizeOf(context).width;
        double letterSpacing = width * 0.002;
        letterSpacing = letterSpacing.clamp(1.0, 3.0); // min 1.0, max 2.5

        return SizedBox(
          width: double.infinity,
          child: Image.asset(
            "assets/images/map.jpg",
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        );
      },
    );
  }
}
