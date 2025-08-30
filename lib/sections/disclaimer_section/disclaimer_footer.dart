import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/sections/disclaimer_section/widgets/footer_details.dart';
import 'package:website/sections/disclaimer_section/widgets/footer_disclaimer.dart';
import 'package:website/sections/disclaimer_section/widgets/footer_links.dart';
import 'package:website/sections/disclaimer_section/widgets/footer_phone.dart';

class DisclaimerFooter extends StatelessWidget {
  const DisclaimerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppConst.primaryColor,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Top Row (3 Columns or stacked)
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 800;
                  return isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Expanded(flex: 2, child: FooterDetails()),
                            SizedBox(width: 40),
                            Expanded(child: FooterPhone()),
                            SizedBox(width: 40),
                            Expanded(child: FooterLinks()),
                          ],
                        )
                      : const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FooterDetails(),
                            SizedBox(height: 16),
                            FooterPhone(),
                            SizedBox(height: 16),
                            FooterLinks(),
                          ],
                        );
                },
              ),

              const SizedBox(height: 24),
              const Divider(color: Colors.white30),
              const SizedBox(height: 16),

              /// Disclaimer Text
              const FooterDisclaimer(),
            ],
          ),
        ),
      ),
    );
  }
}
