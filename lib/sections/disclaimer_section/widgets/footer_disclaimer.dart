import 'package:flutter/material.dart';
import 'package:website/data/content.dart';

class FooterDisclaimer extends StatelessWidget {
  const FooterDisclaimer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      FooterContent.disclaimer,
      style: TextStyle(color: Colors.white70, height: 1.6),
    );
  }
}
