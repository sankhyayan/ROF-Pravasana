import 'package:flutter/material.dart';
import 'package:website/sections/highlights_section/utils/highlight_utils.dart';

class HighlightBackground extends StatelessWidget {
  final String highlight;
  const HighlightBackground({super.key, required this.highlight});

  @override
  Widget build(BuildContext context) {
    final baseImagePath = HighlightUtils.getBGImage(highlight);
    return Opacity(
      opacity: 0.95,
      child: Image.asset(
        baseImagePath,
        fit: BoxFit.cover,
        color: Colors.grey,
        colorBlendMode: BlendMode.modulate,
      ),
    );
  }
}
