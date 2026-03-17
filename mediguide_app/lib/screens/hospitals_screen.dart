import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class HospitalsScreen extends StatefulWidget {
  const HospitalsScreen({super.key});

  @override
  State<HospitalsScreen> createState() => _HospitalsScreenState();
}

class _HospitalsScreenState extends State<HospitalsScreen> {
  final List<String> _cityOptions = const ['Palakkad', 'Thiruvananthapuram'];
  String? _detectedCity;
  String? _selectedCity;
  bool _loading = true;
  bool _useDropdown = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          _useDropdown = true;
          _loading = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
        setState(() {
          _useDropdown = true;
          _loading = false;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
      final placemarks = await placemarkFromCoordinates(position.latitude, position.longitude);
      final city = placemarks.isNotEmpty
          ? (placemarks.first.locality ?? placemarks.first.subAdministrativeArea)
          : null;

      setState(() {
        _detectedCity = city;
        _selectedCity = city;
        _loading = false;
        _useDropdown = city == null || !_cityOptions.contains(city);
      });
    } catch (e) {
      setState(() {
        _useDropdown = true;
        _loading = false;
        _errorMessage = 'Location unavailable. Please select a city.';
      });
    }
  }

  List<Map<String, String>> _hospitalsForCity(String? city) {
    if (city == 'Palakkad') {
      return const [
        {'name': 'District Hospital Palakkad', 'subtitle': '24/7 Emergency • Palakkad'},
        {'name': 'Palakkad Medical Center', 'subtitle': 'Multi-specialty • Malampuzha Road'},
        {'name': 'Ottapalam Taluk Hospital', 'subtitle': 'General care • Ottapalam'},
      ];
    }
    if (city == 'Thiruvananthapuram') {
      return const [
        {'name': 'MCH Trivandrum', 'subtitle': 'Medical College Hospital • 24/7'},
        {'name': 'SAT Hospital', 'subtitle': 'Pediatrics • Medical College'},
        {'name': 'General Hospital TVM', 'subtitle': 'Emergency care • Red Cross Road'},
      ];
    }
    return const [
      {'name': 'City General Hospital', 'subtitle': '24/7 Emergency • Nearby'},
      {'name': 'CarePlus Hospital', 'subtitle': 'Multi-specialty • City Center'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final hospitals = _hospitalsForCity(_selectedCity);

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
                    'Nearby Hospitals',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            if (_loading)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              )
            else
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    if (_useDropdown) ...[
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFe2e8f0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Select City',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 10),
                            DropdownButtonFormField<String>(
                              value: _selectedCity,
                              items: _cityOptions
                                  .map((city) => DropdownMenuItem(value: city, child: Text(city)))
                                  .toList(),
                              onChanged: (value) => setState(() => _selectedCity = value),
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                              ),
                            ),
                            if (_errorMessage != null) ...[
                              const SizedBox(height: 8),
                              Text(
                                _errorMessage!,
                                style: const TextStyle(color: Color(0xFFdc2626)),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ] else if (_detectedCity != null) ...[
                      Text(
                        'Detected city: $_detectedCity',
                        style: const TextStyle(color: Color(0xFF475569)),
                      ),
                      const SizedBox(height: 12),
                    ],
                    ...hospitals.map((hospital) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFe2e8f0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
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
                                color: const Color(0xFFfee2e2),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(Icons.local_hospital, color: Color(0xFFef4444)),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    hospital['name']!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1e293b),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    hospital['subtitle']!,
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
                      );
                    }),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
