import 'package:flutter/material.dart';

class MedicineScreen extends StatefulWidget {
  final String? initialQuery;
  final String? openMedicineName;

  const MedicineScreen({super.key, this.initialQuery, this.openMedicineName});

  @override
  State<MedicineScreen> createState() => _MedicineScreenState();
}

class _MedicineScreenState extends State<MedicineScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _filters = const ['All', 'Tablets', 'Syrup', 'Insulin', 'Ointment'];
  String _selectedFilter = 'All';
  String _query = '';

  final List<Map<String, dynamic>> _medicines = const [
    {
      'name': 'Paracetamol',
      'dosage': '500mg',
      'type': 'Tablets',
      'usage': 'Pain relief and fever reduction.',
      'sideEffects': 'Nausea, rash, or liver issues with overuse.',
      'manufacturer': 'Acme Pharma',
      'icon': Icons.medication_outlined,
    },
    {
      'name': 'Amoxicillin',
      'dosage': '250mg',
      'type': 'Tablets',
      'usage': 'Antibiotic for bacterial infections.',
      'sideEffects': 'Nausea, diarrhea, or mild rash.',
      'manufacturer': 'WellCare Labs',
      'icon': Icons.medication,
    },
    {
      'name': 'Cetirizine',
      'dosage': '10mg',
      'type': 'Tablets',
      'usage': 'Allergy symptom relief.',
      'sideEffects': 'Drowsiness or dry mouth.',
      'manufacturer': 'AllerGenix',
      'icon': Icons.healing_outlined,
    },
    {
      'name': 'Cough Syrup',
      'dosage': '10ml',
      'type': 'Syrup',
      'usage': 'Relieves cough and sore throat.',
      'sideEffects': 'Drowsiness or stomach upset.',
      'manufacturer': 'Respira Health',
      'icon': Icons.local_drink,
    },
    {
      'name': 'Insulin Glargine',
      'dosage': '100 IU/ml',
      'type': 'Insulin',
      'usage': 'Long-acting blood sugar control.',
      'sideEffects': 'Low blood sugar or injection site irritation.',
      'manufacturer': 'GlucoseCare',
      'icon': Icons.opacity,
    },
    {
      'name': 'Hydrocortisone',
      'dosage': '1%',
      'type': 'Ointment',
      'usage': 'Reduces skin inflammation and itching.',
      'sideEffects': 'Skin irritation with prolonged use.',
      'manufacturer': 'Dermal Labs',
      'icon': Icons.spa,
    },
  ];

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null && widget.initialQuery!.trim().isNotEmpty) {
      _query = widget.initialQuery!.trim();
      _searchController.text = _query;
    }

    if (widget.openMedicineName != null && widget.openMedicineName!.trim().isNotEmpty) {
      final targetName = widget.openMedicineName!.trim().toLowerCase();
      final medicine = _medicines.cast<Map<String, dynamic>>().firstWhere(
            (m) => (m['name'] as String).toLowerCase() == targetName,
            orElse: () => const {},
          );

      if (medicine.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _showMedicineDetail(medicine);
        });
      }
    }
  }

  List<Map<String, dynamic>> get _filteredMedicines {
    final lowerQuery = _query.toLowerCase();
    return _medicines.where((medicine) {
      final matchesFilter = _selectedFilter == 'All' || medicine['type'] == _selectedFilter;
      final matchesQuery = medicine['name'].toLowerCase().contains(lowerQuery) ||
          medicine['dosage'].toLowerCase().contains(lowerQuery);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  void _showMedicineDetail(Map<String, dynamic> medicine) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFe0e7ff),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(medicine['icon'], color: const Color(0xFF2563eb)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicine['name'],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${medicine['dosage']} • ${medicine['type']}',
                        style: const TextStyle(color: Color(0xFF64748b)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Usage', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(medicine['usage'], style: const TextStyle(color: Color(0xFF475569))),
            const SizedBox(height: 16),
            const Text('Side Effects', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(medicine['sideEffects'], style: const TextStyle(color: Color(0xFF475569))),
            const SizedBox(height: 16),
            const Text('Manufacturer', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(medicine['manufacturer'], style: const TextStyle(color: Color(0xFF475569))),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
                      color: Colors.white.withAlpha(51),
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
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search medicines or dosage',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  return ChoiceChip(
                    label: Text(filter),
                    selected: _selectedFilter == filter,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                    selectedColor: const Color(0xFF2563eb),
                    labelStyle: TextStyle(
                      color: _selectedFilter == filter ? Colors.white : const Color(0xFF475569),
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey.shade200),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemCount: _filters.length,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: _filteredMedicines.length,
                itemBuilder: (context, index) {
                  final medicine = _filteredMedicines[index];
                  return GestureDetector(
                    onTap: () => _showMedicineDetail(medicine),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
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
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(0xFFe0e7ff),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              medicine['icon'],
                              color: const Color(0xFF2563eb),
                              size: 26,
                            ),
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
                                  '${medicine['dosage']} • ${medicine['type']}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF64748b),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Color(0xFF94a3b8)),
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
