import 'package:flutter/material.dart';

class _ProfileMenuItem {
  final IconData icon;
  final String title;
  final List<Color> gradient;

  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.gradient,
  });
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String _name = 'John Doe';
  static const int _age = 24;
  static const String _bloodGroup = 'O+';
  static const String _emergencyContact = '+91 98765 43210';
  static const String _email = 'john.doe@email.com';

  static const List<_ProfileMenuItem> _menuItems = [
    _ProfileMenuItem(
      icon: Icons.folder_copy_outlined,
      title: 'Medical Records',
      gradient: [Color(0xFFdbeafe), Color(0xFFbfdbfe)],
    ),
    _ProfileMenuItem(
      icon: Icons.medication_outlined,
      title: 'My Medications',
      gradient: [Color(0xFFd1fae5), Color(0xFFa7f3d0)],
    ),
    _ProfileMenuItem(
      icon: Icons.event_available_outlined,
      title: 'Appointments',
      gradient: [Color(0xFFfef3c7), Color(0xFFfde68a)],
    ),
    _ProfileMenuItem(
      icon: Icons.settings_outlined,
      title: 'Settings',
      gradient: [Color(0xFFe0e7ff), Color(0xFFc7d2fe)],
    ),
    _ProfileMenuItem(
      icon: Icons.emergency_outlined,
      title: 'Emergency Contacts',
      gradient: [Color(0xFFfee2e2), Color(0xFFfecaca)],
    ),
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

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF64748b),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF0f172a),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf8fafc),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2563eb), Color(0xFF1d4ed8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(30),
                child: Column(
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(51),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withAlpha(77),
                          width: 4,
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.person_outline, color: Colors.white, size: 46),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      _name,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _email,
                      style: TextStyle(
                        color: Colors.white.withAlpha(230),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFe2e8f0)),
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Profile Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0f172a),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _buildDetailRow('Name', _name),
                      _buildDetailRow('Age', '$_age'),
                      _buildDetailRow('Blood Group', _bloodGroup),
                      _buildDetailRow('Emergency Contact', _emergencyContact),
                    ],
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = _menuItems[index];
                    return GestureDetector(
                      onTap: () => _showToast(context, 'Opening ${item.title}...'),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFe2e8f0)),
                        ),
                        padding: const EdgeInsets.all(18),
                        child: Row(
                          children: [
                            Container(
                              width: 45,
                              height: 45,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: item.gradient,
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(item.icon, color: const Color(0xFF0f172a)),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1e293b),
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Colors.grey.shade400,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: _menuItems.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

