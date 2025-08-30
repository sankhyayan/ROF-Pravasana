import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import '../../global_widgets/section_shell.dart';
import 'widgets/faq_large_layout.dart';
import 'widgets/faq_small_layout.dart';
import 'utils/responsive_utils.dart';

class FaqsSection extends StatelessWidget {
  const FaqsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = ResponsiveUtils.isSmallScreen(context);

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
          // Centered heading
          Text(
            'FAQs',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppConst.primaryColor,
                  fontSize: isSmallScreen ? 24.0 : 30.0,
                ),
          ),
          const SizedBox(height: 20),

          // Responsive layout
          isSmallScreen ? const FaqSmallLayout() : const FaqLargeLayout(),
        ],
      ),
    );
  }
}