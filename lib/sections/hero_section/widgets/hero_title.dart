import 'package:flutter/material.dart';
import '../animations/fade_slide.dart';
import '../../../data/content.dart';
import 'hoverable_text.dart';

class HeroTitle extends StatelessWidget {
  const HeroTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeSlide(
      delay: const Duration(milliseconds: 200),
      child: HoverableText(
        text: HeroContent.title,
        style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: Colors.white,
            ),
      ),
    );
  }
}
