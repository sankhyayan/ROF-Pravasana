import 'package:flutter/material.dart';

class FaqImage extends StatelessWidget {
  final double size;
  final EdgeInsetsGeometry? margin;

  const FaqImage({
    super.key,
    required this.size,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      margin: margin,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(8),
        image: const DecorationImage(
          image: AssetImage("assets/images/FAQ.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}