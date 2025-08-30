import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/data/content.dart';
import 'package:website/global_widgets/section_shell.dart';
import 'package:website/sections/highlights_section/widgets/highlight_tile.dart';

class HighlightsSection extends StatelessWidget {
  const HighlightsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Color(0xFFEFF4FF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Key Highlights',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppConst.primaryColor,
                  fontSize: 30.0,
                ),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 8),
          Text(
            HighlightsContent.hifghlightSubHeading,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.6,
                  color: AppConst.primaryColor,
                ),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 32),

          // Grid of image tiles with overlay text
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.0,
            ),
            itemCount: HighlightsContent.items.length,
            itemBuilder: (context, index) {
              final highlight = HighlightsContent.items[index];
              return HighlightTile(highlight: highlight);
            },
          ),
        ],
      ),
    );
  }
}
