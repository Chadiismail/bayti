import 'package:flutter/material.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  // (name, icon, tile colour). Names match the categories in sample_data.dart
  static const _categories = [
    ('Lighting', Icons.light_outlined, Color(0xFFF8EBCF)),
    ('Furniture', Icons.weekend_outlined, Color(0xFFE3EFEA)),
    ('Wall décor', Icons.crop_portrait, Color(0xFFF0E2DA)),
    ('Plants & vases', Icons.eco_outlined, Color(0xFFE6EFDC)),
    ('Rugs', Icons.view_day_outlined, Color(0xFFEAE3F0)),
    ('Bulbs', Icons.lightbulb_outline, Color(0xFFFBF0C8)),
    ('Electrical', Icons.power_outlined, Color(0xFFE1ECF5)),
    ('Fans & AC', Icons.air, Color(0xFFE6EAEE)),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 4,                 // 4 per row
      shrinkWrap: true,                  // only as tall as its content
      physics: const NeverScrollableScrollPhysics(), // the page scrolls, not the grid
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.68,            // taller than wide: room for 2-line labels
      children: [
        for (final (name, icon, color) in _categories) _tile(name, icon, color),
      ],
    );
  }

  Widget _tile(String name, IconData icon, Color color) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1, // square tile
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, size: 28, color: const Color(0xFF2B2824)),
          ),
        ),
        const SizedBox(height: 6),
        Text(name,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}