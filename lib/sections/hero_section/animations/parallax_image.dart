import 'package:flutter/material.dart';

class ParallaxImage extends StatefulWidget {
  final String asset;
  const ParallaxImage({super.key, required this.asset});

  @override
  State<ParallaxImage> createState() => _ParallaxImageState();
}

class _ParallaxImageState extends State<ParallaxImage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _zoom;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 6))
      ..repeat(reverse: true);
    _zoom = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();  
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _zoom,
      builder: (context, child) {
        return ClipRRect(
          child: Transform.scale(scale: _zoom.value, child: child),
        );
      },
      child: Image.asset(widget.asset, fit: BoxFit.cover, width: double.infinity),
    );
  }
}
