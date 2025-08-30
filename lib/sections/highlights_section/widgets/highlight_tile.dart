import 'package:flutter/material.dart';
import 'highlight_background.dart';
import 'highlight_content.dart';

class HighlightTile extends StatefulWidget {
  final String highlight;
  const HighlightTile({super.key, required this.highlight});

  @override
  State<HighlightTile> createState() => _HighlightTileState();
}

class _HighlightTileState extends State<HighlightTile> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedScale(
        scale: _hovering ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(_hovering ? 0.25 : 0.1),
                blurRadius: _hovering ? 14 : 8,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                HighlightBackground(highlight: widget.highlight),
                HighlightContent(
                  highlight: widget.highlight,
                  hovering: _hovering,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
