// doctors_screen.dart
import 'package:flutter/material.dart';

class DoctorsScreen extends StatelessWidget {
  const DoctorsScreen({super.key});

  final List<Map<String, dynamic>> doctors = const [
    {
      'name': 'Dr. John Smith',
      'subtitle': 'Cardiologist • 15 years exp',
      'gradient': [Color(0xFFdbeafe), Color(0xFFbfdbfe)],
      'emoji': '👨‍⚕️',
    },
    {
      'name': 'Dr. Sarah Johnson',
      'subtitle': 'Dermatologist • 10 years exp',
      'gradient': [Color(0xFFfce7f3), Color(0xFFfbcfe8)],
      'emoji': '👩‍⚕️',
    },
    {
      'name': 'Dr. Michael Chen',
      'subtitle': 'Pediatrician • 12 years exp',
      'gradient': [Color(0xFFd1fae5), Color(0xFFa7f3d0)],
      'emoji': '👨‍⚕️',
    },
    {
      'name': 'Dr. Emily Brown',
      'subtitle': 'Neurologist • 18 years exp',
      'gradient': [Color(0xFFfef3c7), Color(0xFFfde68a)],
      'emoji': '👩‍⚕️',
    },
    {
      'name': 'Dr. David Wilson',
      'subtitle': 'Orthopedic • 14 years exp',
      'gradient': [Color(0xFFfee2e2), Color(0xFFfecaca)],
      'emoji': '👨‍⚕️',
    },
  ];

  void _showToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8fafc),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2563eb), Color(0xFF1d4ed8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    'Nearby Doctors',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: doctors.length,
                itemBuilder: (context, index) {
                  final doctor = doctors[index];
                  return GestureDetector(
                    onTap: () => _showToast(context, 'Contacting ${doctor['name']}...'),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFe2e8f0)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: doctor['gradient'],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Center(child: Text(doctor['emoji'], style: const TextStyle(fontSize: 24))),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doctor['name'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1e293b),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  doctor['subtitle'],
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF64748b),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: const Color(0xFFf8fafc),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Color(0xFF2563eb),
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}