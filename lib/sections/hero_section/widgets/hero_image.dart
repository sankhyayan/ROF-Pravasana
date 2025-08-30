import 'package:flutter/material.dart';
import '../animations/parallax_image.dart';

class HeroImage extends StatelessWidget {
  const HeroImage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(0.0),
      child: ParallaxImage(asset: "assets/images/hero.png"),
    );
  }
}
