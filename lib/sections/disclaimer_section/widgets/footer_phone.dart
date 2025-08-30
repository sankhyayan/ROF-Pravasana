import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website/core/constants.dart';

class FooterPhone extends StatelessWidget {
  const FooterPhone({super.key});

  Future<void> _launchPhoneNumber(BuildContext context, String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    
    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not launch phone app'),
            backgroundColor: AppConst.primaryColor,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: AppConst.primaryColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Phone Number",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        
        // First phone number
        GestureDetector(
          onTap: () => _launchPhoneNumber(context, AppConst.phone1),
          child: const Text(
            AppConst.phone1,
            style: TextStyle(
              color: Colors.white70,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
        
        const SizedBox(height: 4),
        
        // Second phone number
        GestureDetector(
          onTap: () => _launchPhoneNumber(context, AppConst.phone2),
          child: const Text(
            AppConst.phone2,
            style: TextStyle(
              color: Colors.white70,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}