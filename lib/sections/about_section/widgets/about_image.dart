import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import '../utils/image_loader.dart';

class AboutImage extends StatelessWidget {
  final String imagePath;
  final double maxHeight;
  final double maxWidth;
  final double minHeight;

  const AboutImage({
    super.key,
    required this.imagePath,
    this.maxHeight = 400,
    this.maxWidth = 400,
    this.minHeight = 200,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey[300]!,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        constraints: BoxConstraints(
          maxHeight: maxHeight,
          maxWidth: maxWidth,
          minHeight: minHeight,
        ),
        child: ImageLoader(
          imagePath: imagePath,
          errorColor: AppConst.primaryColor,
        ),
      ),
    );
  }
}