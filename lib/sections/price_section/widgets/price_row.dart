import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website/core/constants.dart';

class PriceRow {
  
  static TableRow build(List<String> cells,
      {bool isHeader = false, bool isQuote = false}) {
        
    return TableRow(
      decoration: isHeader
          ? const BoxDecoration(color: Colors.white) // White background header
          : null,
      children: cells.map((cell) {
        final isQuoteCell = isQuote && cell == "Get Quote";

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          alignment: Alignment.center,
          child: isQuoteCell
              ? InkWell(
                  onTap: () async{
                    final Uri qoutationLink = Uri.parse(AppConst.qoutationLink);
                    await launchUrl(qoutationLink);
                  },
                  child: Text(
                    cell,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                )
              : Text(
                  cell,
                  style: TextStyle(
                    color: isHeader ? AppConst.primaryColor : Colors.white,
                    fontSize: 16,
                    fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
        );
      }).toList(),
    );
  }
}
