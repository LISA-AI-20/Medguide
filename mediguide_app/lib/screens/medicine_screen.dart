// medicine_screen.dart
import 'package:flutter/material.dart';

class MedicineScreen extends StatelessWidget {
  const MedicineScreen({super.key});

  final List<Map<String, dynamic>> medicines = const [
    {
      'name': 'Paracetamol',
      'subtitle': 'Pain reliever & fever reducer',
      'gradient': [Color(0xFFfee2e2), Color(0xFFfecaca)],
    },
    {
      'name': 'Ibuprofen',
      'subtitle': 'Anti-inflammatory & pain relief',
      'gradient': [Color(0xFFdbeafe), Color(0xFFbfdbfe)],
    },
    {
      'name': 'Amoxicillin',
      'subtitle': 'Antibiotic for bacterial infections',
      'gradient': [Color(0xFFd1fae5), Color(0xFFa7f3d0)],
    },
    {
      'name': 'Cetirizine',
      'subtitle': 'Antihistamine for allergies',
      'gradient': [Color(0xFFfef3c7), Color(0xFFfde68a)],
    },
    {
      'name': 'Omeprazole',
      'subtitle': 'Reduces stomach acid',
      'gradient': [Color(0xFFe0e7ff), Color(0xFFc7d2fe)],
    },
    {
      'name': 'Aspirin',
      'subtitle': 'Pain relief & blood thinner',
      'gradient': [Color(0xFFfce7f3), Color(0xFFfbcfe8)],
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
                    'Medicine List',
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
                itemCount: medicines.length,
                itemBuilder: (context, index) {
                  final medicine = medicines[index];
                  return GestureDetector(
                    onTap: () => _showToast(context, '${medicine['name']} details viewed'),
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
                                colors: medicine['gradient'],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Center(child: Text('💊', style: TextStyle(fontSize: 24))),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  medicine['name'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1e293b),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  medicine['subtitle'],
                                  style: const TextStyle(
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