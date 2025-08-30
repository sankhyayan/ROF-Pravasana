import 'package:flutter/material.dart';
import 'package:website/data/content.dart';

class FooterDetails extends StatelessWidget {
  const FooterDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Details",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        SizedBox(height: 8),
        Text(
          FooterContent.footerDetails,
          style: TextStyle(color: Colors.white70, height: 1.5),
        ),
      ],
    );
  }
}
