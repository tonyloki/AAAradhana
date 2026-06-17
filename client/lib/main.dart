import 'package:flutter/material.dart';
import 'features/booking/presentation/screens/booking_review_screen.dart';
import 'features/booking/presentation/screens/booking_history_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const Color primaryBrown = Color(0xFF8D3B03);
  static const Color accentPeach = Color(0xFFFFF3EC);
  static const Color bgCream = Color(0xFFFAF6F2);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aaradhana - Temple Bookings & Prasadam',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBrown,
          primary: primaryBrown,
          background: bgCream,
        ),
        fontFamily: 'Roboto', // Default fallback, matches Outfit/Inter spacing
      ),
      home: const DemoDashboardScreen(),
    );
  }
}

class DemoDashboardScreen extends StatelessWidget {
  const DemoDashboardScreen({super.key});

  static const Color primaryBrown = Color(0xFF8D3B03);
  static const Color accentPeach = Color(0xFFFFF3EC);
  static const Color textDark = Color(0xFF2A1C15);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),
              // Brand Logo / Icon
              Center(
                child: Column(
                  children: [
                    Container(
                      height: 80,
                      width: 80,
                      decoration: const BoxDecoration(
                        color: primaryBrown,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.temple_hindu_outlined,
                        size: 44,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Aaradhana',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Internship MVP Project Launcher',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: primaryBrown.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              const Text(
                'COMPLETED MODULES',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 12),

              // Module 1: Booking Review Screen launcher
              _buildLauncherCard(
                context,
                title: 'Abhishekam Booking Checkout',
                description: 'Review details, devotee details, toggle Prasadam delivery inline, and verify automated pricing calculations.',
                icon: Icons.reviews_outlined,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const BookingReviewScreen()),
                  );
                },
              ),
              const SizedBox(height: 16),

              // Module 2: Booking History Screen launcher
              _buildLauncherCard(
                context,
                title: 'Devotee Booking History',
                description: 'View list of bookings, fetch real-time data from NeonDB, display official E-Tickets with entry QR code, and track shipping status.',
                icon: Icons.history_edu,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const BookingHistoryScreen()),
                  );
                },
              ),

              const Spacer(),
              // Tech Stack Summary Info Footer
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: accentPeach),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Architecture & Tech Stack Summary',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryBrown),
                    ),
                    SizedBox(height: 8),
                    _buildTechBullet('GoFiber Backend Server', 'Connected to PostgreSQL (NeonDB) with SQLC type-safe database queries.'),
                    _buildTechBullet('Database Autoload', 'Tables auto-migrate from schema.sql on backend startup.'),
                    _buildTechBullet('Logistics Simulation', 'Shiprocket mock logistics tracker and status webhook simulation.'),
                    _buildTechBullet('Modular Flutter Architecture', 'Standardized schemas ready for teammate branch integrations.'),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLauncherCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: accentPeach, width: 1.5),
      ),
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accentPeach,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: primaryBrown, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildTechBullet(String title, String detail) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, color: primaryBrown)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 11, color: Colors.grey, height: 1.3),
                children: [
                  TextSpan(text: '$title: ', style: const TextStyle(fontWeight: FontWeight.bold, color: textDark)),
                  TextSpan(text: detail),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
