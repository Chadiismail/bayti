import 'package:flutter/material.dart';

class TrustBadges extends StatelessWidget {
  const TrustBadges({super.key});

  static const Color green = Color(0xFF1E5E4A);
  static const Color lightGreen = Color(0xFFE6EFEA);

  @override
  Widget build(BuildContext context) {
    // IntrinsicHeight + stretch = all pills get the height of the tallest one
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _badge(Icons.play_arrow, 'Real videos')),
          const SizedBox(width: 8),
          Expanded(child: _badge(Icons.payments_outlined, 'Cash on delivery')),
          const SizedBox(width: 8),
          Expanded(child: _badge(Icons.straighten, 'Size verified')),
        ],
      ),
    );
  }

  // Builds one pill: icon + label on a light green background
  Widget _badge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: lightGreen,
        borderRadius: BorderRadius.circular(20), // round ends = pill shape
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 16, color: green),
          const SizedBox(width: 6),
          Flexible( // lets long labels wrap instead of overflowing
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: green,
              ),
            ),
          ),
        ],
      ),
    );
  }
}