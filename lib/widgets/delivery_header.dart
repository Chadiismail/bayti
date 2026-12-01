import 'package:flutter/material.dart';

class DeliveryHeader extends StatelessWidget {
  const DeliveryHeader({super.key});

  // Bayti colours, used only in this file for now
  static const Color green = Color(0xFF1E5E4A);
  static const Color yellow = Color(0xFFF2C14E);

  @override
  Widget build(BuildContext context) {
    return Row(
      // Pushes the two children to opposite ends of the row
      // spaceBetween : first child sits at the far left and the last at the far right.
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Deliver to',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 2), // small gap between the lines
            const Row(
              children: [
                Text(
                  'Beirut, Achrafieh',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.keyboard_arrow_down),
              ],
            ),
          ],
        ),

        // RIGHT: cart button with a badge on top
        Stack(
          clipBehavior: Clip.none, // lets the badge stick out past the circle
          children: [
            // Layer 1: the green circle with the cart icon
            const CircleAvatar(
              radius: 24,
              backgroundColor: green,
              child: Icon(Icons.shopping_cart_outlined, color: Colors.white),
            ),
            // Layer 2: the yellow badge, pinned to the top-right corner
            const Positioned(
              top: -4,
              right: -4,
              child: CircleAvatar(
                radius: 10,
                backgroundColor: yellow,
                child: Text(
                  '2',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
