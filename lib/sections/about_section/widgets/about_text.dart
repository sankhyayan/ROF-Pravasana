import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import '../../../data/content.dart';

class AboutText extends StatelessWidget {
  const AboutText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 40.0),
      child: Text(
        AboutContent.body,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.6,
              color: AppConst.primaryColor,
            ),
      ),
    );
  }
}