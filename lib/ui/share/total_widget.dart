import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pizzeria/ui/share/pizzeria_style.dart';

class TotalWidget extends StatelessWidget {
  final double price;

  const TotalWidget({
    super.key,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(locale: 'fr_FR', symbol: '€');

    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Total',
                style: PizzeriaStyle.totalTextStyle,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                formatter.format(price),
                style: PizzeriaStyle.totalTextStyle,
                textAlign: TextAlign.right,
              ),
            ),
          ),
        ],
      ),
    );
  }
}