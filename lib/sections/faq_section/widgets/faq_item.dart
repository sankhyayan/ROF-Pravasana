import 'package:flutter/material.dart';
import 'package:website/core/constants.dart';

class FaqItem extends StatefulWidget {
  const FaqItem({super.key, required this.q, required this.a});
  final String q; final String a;
  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool open = false;
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: AppConst.primaryColor)),
      child: InkWell(
        onTap: () => setState(() => open = !open),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(widget.q, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700,color: AppConst.primaryColor))),
                  Icon(open ? Icons.expand_less : Icons.expand_more),
                ],
              ),
              if (open) ...[
                const SizedBox(height: 8),
                Text(
                  widget.a,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6,color: AppConst.primaryColor,),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}