import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class PharmacyScreen extends StatefulWidget {
  const PharmacyScreen({super.key});

  @override
  State<PharmacyScreen> createState() => _PharmacyScreenState();
}

class _PharmacyScreenState extends State<PharmacyScreen> {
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

  List<Map<String, String>> _pharmaciesForCity(String? city) {
    if (city == 'Palakkad') {
      return const [
        {'name': 'Palakkad Health Pharmacy', 'subtitle': 'Open 24/7 • Near Stadium'},
        {'name': 'Malabar Meds', 'subtitle': '8AM - 10PM • Coimbatore Road'},
        {'name': 'Olavakkode Pharmacy', 'subtitle': '9AM - 9PM • Railway Station Road'},
      ];
    }
    if (city == 'Thiruvananthapuram') {
      return const [
        {'name': 'MCH MedStore', 'subtitle': 'Open 24/7 • Medical College'},
        {'name': 'Trivandrum Central Pharmacy', 'subtitle': '8AM - 10PM • MG Road'},
        {'name': 'Kowdiar Pharmacy', 'subtitle': '9AM - 9PM • Kowdiar Junction'},
      ];
    }
    return const [
      {'name': 'CityCare Pharmacy', 'subtitle': 'Open 9AM - 9PM • Nearby'},
      {'name': 'Wellness Pharmacy', 'subtitle': '8AM - 10PM • City Center'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final pharmacies = _pharmaciesForCity(_selectedCity);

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
                    'Nearby Pharmacies',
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
                    ...pharmacies.map((pharmacy) {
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
                                color: const Color(0xFFdbeafe),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(Icons.local_pharmacy, color: Color(0xFF2563eb)),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    pharmacy['name']!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF1e293b),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    pharmacy['subtitle']!,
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
