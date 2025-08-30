import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import '../../global_widgets/section_shell.dart';
import 'widgets/about_text.dart';
import 'widgets/about_image.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Centered Heading
          _buildHeading(context),
          const SizedBox(height: 20),

          // Body text + image row
          _buildContentRow(context),
        ],
      ),
    );
  }

  Widget _buildHeading(BuildContext context) {
    return Text(
      'About ROF Pravasa',
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            color:AppConst.primaryColor,
            fontSize: 30.0,
          ),
    );
  }

  Widget _buildContentRow(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side → Body text
        const Expanded(
          flex: 2,
          child: AboutText(),
        ),

        // Right side → Image
        Expanded(
          flex: 1,
          child: AboutImage(
            imagePath: 'assets/images/about.png',
            maxHeight: 400,
            maxWidth: 400,
            minHeight: 200,
          ),
        ),
      ],
    );
  }
}