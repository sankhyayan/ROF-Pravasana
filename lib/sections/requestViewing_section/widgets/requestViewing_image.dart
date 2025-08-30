import 'package:flutter/material.dart';

class ContactImage extends StatelessWidget {
  const ContactImage({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    Container(
      height: 400,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        image: const DecorationImage(
          image: AssetImage("assets/images/viewing.png"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}