import 'package:flutter/material.dart';
import 'package:website/data/content.dart';
import 'package:website/sections/faq_section/widgets/faq_item.dart';
import 'faq_image.dart';

class FaqSmallLayout extends StatelessWidget {
  const FaqSmallLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Image on top
        const FaqImage(
          size: 400,
          margin: EdgeInsets.only(bottom: 20),
        ),

        // FAQs list
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final it in FaqsContent.items) ...[
              FaqItem(q: it.q, a: it.a),
              const SizedBox(height: 16),
            ],
          ],
        ),
      ],
    );
  }
}