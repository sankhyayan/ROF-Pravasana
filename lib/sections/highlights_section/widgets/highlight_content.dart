import 'package:flutter/material.dart';
import 'package:website/sections/highlights_section/utils/highlight_utils.dart';

class HighlightContent extends StatelessWidget {
  final String highlight;
  final bool hovering;
  const HighlightContent({
    super.key,
    required this.highlight,
    required this.hovering,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: AnimatedScale(
        scale: hovering ? 1.1 : 1.0,
        duration: const Duration(milliseconds: 250),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              HighlightUtils.getIcon(highlight),
              size: 36,
              color: Colors.white,
            ),
            const SizedBox(height: 12),
            Text(
              highlight,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    offset: Offset(1, 1),
                    blurRadius: 4,
                    color: Colors.black45,
                  ),
                ],
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
