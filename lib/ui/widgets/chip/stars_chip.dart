// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double ratingStar;
  const StarsChip({super.key, required this.ratingStar});

  @override
  Widget build(BuildContext context) {
    return Chip(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      avatar: const Icon(Icons.star, size: 18, color: Colors.yellow),
      label: Text(ratingStar.toStringAsFixed(2)),
    );
  }
}
