import 'package:flutter/material.dart';
import '../animations/fade_slide.dart';
import '../../../data/content.dart';

class HeroSubtitle extends StatelessWidget {
  const HeroSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeSlide(
      delay: const Duration(milliseconds: 400),
      child: Text(
        HeroContent.subtitle,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontSize: 20,
            ),
      ),
    );
  }
}
