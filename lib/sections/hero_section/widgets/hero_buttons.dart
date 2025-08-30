import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website/core/constants.dart';
import '../animations/scale_in.dart';

class HeroButtons extends StatefulWidget {
  const HeroButtons({super.key});

  @override
  State<HeroButtons> createState() => _HeroButtonsState();
}

class _HeroButtonsState extends State<HeroButtons> {
  
  Future<void> _makePhoneCall() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: AppConst.phone1);
    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not launch phone app')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error making phone call')),
        );
      }
    }
  }

  Future<void> _openBrochureLink() async {
    final Uri brochureUri = Uri.parse(AppConst.brochureLink);
    try {
      if (await canLaunchUrl(brochureUri)) {
        await launchUrl(brochureUri);
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Could not open brochure link')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error opening brochure')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ScaleIn(
          delay: const Duration(milliseconds: 800),
          child: ElevatedButton(
            onPressed: _makePhoneCall,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConst.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 22),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
            ),
            child: Text(
              "Enquire Now",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.6,
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        ScaleIn(
          delay: const Duration(milliseconds: 1000),
          child: OutlinedButton(
            onPressed: _openBrochureLink,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.white, width: 2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 21),
              elevation: 3,
            ),
            child: Text(
              "Download Brochure",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                height: 1.6,
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}