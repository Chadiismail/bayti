import 'package:flutter/material.dart';

class Product {
  final String name;
  final String category;
  final double width;
  final double height;
  final double depth;
  final double price;

  // card details
  final String duration;
  final Color color;
  final IconData icon;

  // constructor
  const Product({
    required this.name,
    required this.category,
    required this.width,
    required this.height,
    required this.depth,
    required this.price,
    required this.duration,
    required this.color,
    required this.icon,
  });
}
