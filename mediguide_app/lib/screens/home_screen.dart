import 'dart:async';

import 'package:flutter/material.dart';

import 'package:mediguide/data/medicine_data.dart';
import 'package:mediguide/screens/chatbot_screen.dart';
import 'package:mediguide/screens/doctors_screen.dart';
import 'package:mediguide/screens/hospitals_screen.dart';
import 'package:mediguide/screens/medicine_screen.dart';
import 'package:mediguide/screens/pharmacy_screen.dart';
import 'package:mediguide/screens/profile_screen.dart';
import 'package:mediguide/screens/scan_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _currentTime = '';
  Timer? _clockTimer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateTime();
    });
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  void _updateTime() {
    final now = DateTime.now();
    if (!mounted) return;
    setState(() {
      _currentTime = '${now.hour}:${now.minute.toString().padLeft(2, '0')}';
    });
  }

  void _showNotification() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notifications'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('• Appointment reminder for tomorrow'),
            SizedBox(height: 8),
            Text('• New health tip available'),
            SizedBox(height: 8),
            Text('• Prescription ready for pickup'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _onSearch(String query) {
    final lowerQuery = query.toLowerCase();
    final exactMedicine = findMedicineExact(query);
    if (exactMedicine != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MedicineScreen(
            initialQuery: exactMedicine.name,
            openMedicineName: exactMedicine.name,
          ),
        ),
      );
      return;
    }

    final looksLikeMedicine = kMedicines.any((m) => m.name.toLowerCase().contains(lowerQuery));
    if (looksLikeMedicine) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MedicineScreen(initialQuery: query),
        ),
      );
      return;
    }

    if (lowerQuery.contains('hospital')) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const HospitalsScreen()));
    } else if (lowerQuery.contains('doctor')) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const DoctorsScreen()));
    } else if (lowerQuery.contains('medicine') || lowerQuery.contains('drug')) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicineScreen()));
    } else if (lowerQuery.contains('pharmacy')) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => const PharmacyScreen()));
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChatbotScreen(initialMessage: query),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8fafc),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Status Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _currentTime,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.signal_cellular_alt, size: 18, color: Colors.grey.shade800),
                        const SizedBox(width: 4),
                        Icon(Icons.wifi, size: 18, color: Colors.grey.shade800),
                        const SizedBox(width: 4),
                        Icon(Icons.battery_full, size: 24, color: Colors.grey.shade800),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Header
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2563eb), Color(0xFF1d4ed8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.show_chart,
                              color: Colors.white,
                              size: 32,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'MediGuide',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withAlpha(51),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: IconButton(
                                    icon: const Icon(Icons.notifications_outlined, color: Colors.white),
                                    onPressed: _showNotification,
                                  ),
                                ),
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(51),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.person_outline, color: Colors.white),
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(242),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: TextField(
                        onSubmitted: _onSearch,
                        decoration: InputDecoration(
                          hintText: 'Search symptoms or medicine...',
                          hintStyle: TextStyle(color: Colors.grey.shade400),
                          prefixIcon: Icon(Icons.search, color: Colors.grey.shade400),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Dashboard
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Quick Services',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1e293b),
                      ),
                    ),
                    const SizedBox(height: 20),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      mainAxisSpacing: 15,
                      crossAxisSpacing: 15,
                      children: [
                        _buildFeatureCard('🏥', 'Nearby Hospitals', () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const HospitalsScreen()));
                        }, 0),
                        _buildFeatureCard('👨‍⚕️', 'Nearby Doctors', () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const DoctorsScreen()));
                        }, 1),
                        _buildFeatureCard('🤖', 'AI Health Chatbot', () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatbotScreen()));
                        }, 2),
                        _buildFeatureCard('💊', 'Medicine List', () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicineScreen()));
                        }, 3),
                        _buildFeatureCard('🏪', 'Nearby Pharmacies', () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const PharmacyScreen()));
                        }, 4),
                        _buildFeatureCard('📷', 'Scan Prescription', () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanScreen()));
                        }, 5),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Welcome Banner
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFdbeafe), Color(0xFFbfdbfe)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(15),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Center(child: Text('💡', style: TextStyle(fontSize: 30))),
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Health Tip of the Day',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1e293b),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Stay hydrated! Drink at least 8 glasses of water daily for better health.',
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xFF64748b),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Health Tips
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daily Health Tips',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1e293b),
                      ),
                    ),
                    const SizedBox(height: 15),
                    _buildTipCard('🥗', 'Eat Balanced Meals', 'Include fruits, vegetables, and proteins in every meal for optimal nutrition.'),
                    const SizedBox(height: 12),
                    _buildTipCard('🏃', 'Exercise Regularly', '30 minutes of moderate exercise daily can improve your overall health.'),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(String emoji, String title, VoidCallback onTap, int index) {
    final gradients = [
      [const Color(0xFFfee2e2), const Color(0xFFfecaca)],
      [const Color(0xFFdbeafe), const Color(0xFFbfdbfe)],
      [const Color(0xFFd1fae5), const Color(0xFFa7f3d0)],
      [const Color(0xFFfef3c7), const Color(0xFFfde68a)],
      [const Color(0xFFe0e7ff), const Color(0xFFc7d2fe)],
      [const Color(0xFFfae8ff), const Color(0xFFf5d0fe)],
    ];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFe2e8f0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(15),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        padding: const EdgeInsets.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradients[index],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 28))),
            ),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1e293b),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(String emoji, String title, String text) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFe2e8f0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFd1fae5), Color(0xFFa7f3d0)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 20))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1e293b),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748b),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
