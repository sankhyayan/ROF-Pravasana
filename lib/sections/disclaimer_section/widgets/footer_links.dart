import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website/core/constants.dart';

class FooterLinks extends StatelessWidget {
  const FooterLinks({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Other Links",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => launchUrl(Uri.parse(AppConst.privacyPolicyLink)),//todo: add these links to content file
          child: const Text(
            "Privacy Policy",
            style: TextStyle(color: Colors.white70),
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: () => launchUrl(Uri.parse(AppConst.disclaimerLink)),
          child: const Text(
            "Disclaimer",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      ],
    );
  }
}
