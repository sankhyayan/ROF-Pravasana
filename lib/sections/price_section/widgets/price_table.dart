import 'package:flutter/material.dart';
import 'package:website/data/content.dart';
import 'price_row.dart';

class PriceTable extends StatelessWidget {
  const PriceTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Table(
      border: TableBorder.all(color: Colors.white, width: 1),
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
      },
      children: [
        // Header Row
        PriceRow.build(["Configuration", "Area", "Price"], isHeader: true),

        // Data Rows from PriceData
        ...PriceData.rows.map(
          (row) => PriceRow.build(row.cells, isQuote: row.isQuote),
        ),
      ],
    );
  }
}
