import 'package:flutter/material.dart';
import 'widgets/hero_title.dart';
import 'widgets/hero_subtitle.dart';
import 'widgets/hero_buttons.dart';
import 'widgets/hero_image.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      height: size.height,
      width: size.width,
      child: Stack(
        fit: StackFit.expand,
        children: [
          /// Background Hero Image (fills entire area)
          const HeroImage(),

          /// Foreground content (title, subtitle, buttons)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                HeroTitle(),
                SizedBox(height: 16),
                HeroSubtitle(),
                SizedBox(height: 12),
                HeroButtons(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
