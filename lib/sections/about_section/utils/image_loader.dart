import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';

class ImageLoader extends StatelessWidget {
  final String imagePath;
  final Color errorColor;

  const ImageLoader({
    super.key,
    required this.imagePath,
    this.errorColor = AppConst.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: precacheImage(
        AssetImage(imagePath),
        context,
      ),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoadingState();
        } else if (snapshot.hasError) {
          return _buildErrorState('Failed to load image');
        } else {
          return _buildImage();
        }
      },
    );
  }

  Widget _buildLoadingState() {
    return Container(
      color: Colors.grey[100],
      alignment: Alignment.center,
      child: CircularProgressIndicator(
        color: errorColor,
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            color: errorColor,
            size: 40,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(
              color: errorColor,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildImage() {
    return Image.asset(
      imagePath,
      fit: BoxFit.fill,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return _buildErrorState('Image not found');
      },
    );
  }
}