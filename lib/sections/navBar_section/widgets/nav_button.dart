import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';

/// Builds either a Contact button (Elevated) or normal TextButton
class NavButton extends StatelessWidget {
  final String item;
  final VoidCallback onTap;

  const NavButton({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (item == 'Contact') {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConst.primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 3,
          ),
          child: const Text("Contact"),
        ),
      );
    } else {
      return TextButton(
        onPressed: onTap,
        child: Text(item,style: TextStyle(color: AppConst.primaryColor),),
      );
    }
  }
}
