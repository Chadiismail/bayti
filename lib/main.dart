import 'package:flutter/material.dart';

import 'widgets/delivery_header.dart';
import 'widgets/trust_badges.dart';
import 'widgets/video_card.dart';
import 'widgets/category_grid.dart';
import 'widgets/bottom_nav.dart';
import 'data/sample_data.dart';

void main() {
  runApp(const BaytiApp());
}

class BaytiApp extends StatelessWidget {
  const BaytiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bayti',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1E5E4A),
        scaffoldBackgroundColor: const Color(0xFFFAF7F2),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(),
      body: SafeArea(
        // ListView = a Column that can scroll
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const DeliveryHeader(),
            const SizedBox(height: 16),
            const TrustBadges(),
            const SizedBox(height: 24),

            // Watch & shop section
            _sectionTitle('Watch & shop'),
            const SizedBox(height: 2),
            Text(
              'Real size, filmed by the seller',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 230,
              // A horizontal list that builds one VideoCard per product
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                separatorBuilder: (context, i) => const SizedBox(width: 12),
                itemBuilder: (context, i) => VideoCard(product: products[i]),
              ),
            ),

            // Shop by category section
            const SizedBox(height: 24),
            _sectionTitle('Shop by category'),
            const SizedBox(height: 12),
            const CategoryGrid(),
          ],
        ),
      ),
    );
  }

  // Title on the left, "See all" on the right
  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Text(
          'See all',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E5E4A),
          ),
        ),
      ],
    );
  }
}
