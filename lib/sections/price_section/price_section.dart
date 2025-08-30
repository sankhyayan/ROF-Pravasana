import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';
import 'package:website/sections/price_section/widgets/price_table.dart';

class PriceSection extends StatelessWidget {
  const PriceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppConst.primaryColor, // Dark green background
      padding: const EdgeInsets.all(50), // Increased outer padding
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Heading
          Text(
            "ROF Pravasa Price List",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: 30),

          // Table
          PriceTable(),
        ],
      ),
    );
  }
}
