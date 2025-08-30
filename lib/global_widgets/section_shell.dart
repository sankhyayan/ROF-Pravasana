import 'package:flutter/material.dart';

class SectionShell extends StatelessWidget {
  const SectionShell({super.key, required this.child, this.color, this.decoration});
  final Widget child;
  final Color? color; // Optional solid color
  final Decoration? decoration; // Optional decoration (e.g., gradient)

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: decoration ?? (color != null ? BoxDecoration(color: color) : null),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: child,
        ),
      ),
    );
  }
}