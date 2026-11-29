import 'package:flutter/material.dart';

import '../models/product.dart';

class VideoCard extends StatelessWidget {
  final Product product;
  const VideoCard({super.key, required this.product});

  static const Color green = Color(0xFF1E5E4A);
  static const Color yellow = Color(0xFFF2C14E);

  // 40.0 -> "40", but 8.6 stays "8.6"
  String _num(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  @override
  Widget build(BuildContext context) {
    // Bottom panel = the product colour mixed 65% with black
    final bottomColor = Color.lerp(product.color, Colors.black, 0.65)!;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16), // rounds the corners
      child: SizedBox(
        width: 150,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TOP: the "video" area (icon for now, real video later)
            Expanded(
              child: Container(
                color: product.color,
                child: Stack(
                  children: [
                    Align(
                      // (x, y): 0 = middle, 1 = edge. Moves the icon lower
                      alignment: const Alignment(0, 0.4),
                      child: Icon(
                        product.icon,
                        size: 56,
                        color: Colors.white70,
                      ),
                    ),
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _chip(
                            Icons.play_arrow,
                            product.duration,
                            Colors.black54,
                            Colors.white,
                          ),
                          const SizedBox(height: 6),
                          _chip(
                            Icons.straighten,
                            'Size verified',
                            Colors.white,
                            green,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOTTOM: name, real size, price
            Container(
              color: bottomColor,
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis, // "..." if too long
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'W ${_num(product.width)} × H ${_num(product.height)} × D ${_num(product.depth)} cm',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${_num(product.price)}',
                    style: const TextStyle(
                      color: yellow,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Small rounded label: icon + text (used for duration and "Size verified")
  Widget _chip(IconData icon, String label, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // chip is only as wide as its content
        children: [
          Icon(icon, size: 12, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
