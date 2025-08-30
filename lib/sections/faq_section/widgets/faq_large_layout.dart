import 'package:flutter/material.dart';
import 'package:website/data/content.dart';
import 'package:website/sections/faq_section/widgets/faq_item.dart';
import 'faq_image.dart';

class FaqLargeLayout extends StatelessWidget {
  const FaqLargeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left side → Image
        const FaqImage(
          size: 400,
        ),
        const SizedBox(width: 24),

        // Right side → FAQs list
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final it in FaqsContent.items) ...[
                FaqItem(q: it.q, a: it.a),
                const SizedBox(height: 8),
              ],
            ],
          ),
        ),
      ],
    );
  }
}