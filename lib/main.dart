import 'package:flutter/material.dart';

import 'widgets/trust_badges.dart';
import 'widgets/delivery_header.dart';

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
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [DeliveryHeader(), SizedBox(height: 16), TrustBadges()],
          ),
        ),
      ),
    );
  }
}
