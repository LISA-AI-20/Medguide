import 'package:flutter/material.dart';

class MedicineInfo {
  final String name;
  final String dosage;
  final String type;
  final String usage;
  final String sideEffects;
  final String manufacturer;
  final IconData icon;

  const MedicineInfo({
    required this.name,
    required this.dosage,
    required this.type,
    required this.usage,
    required this.sideEffects,
    required this.manufacturer,
    required this.icon,
  });
}

const List<String> kMedicineFilters = ['All', 'Tablets', 'Syrup', 'Insulin', 'Ointment'];

const List<MedicineInfo> kMedicines = [
  MedicineInfo(
    name: 'Paracetamol',
    dosage: '500mg',
    type: 'Tablets',
    usage: 'Pain relief and fever reduction.',
    sideEffects: 'Nausea, rash, or liver issues with overuse.',
    manufacturer: 'Acme Pharma',
    icon: Icons.medication_outlined,
  ),
  MedicineInfo(
    name: 'Amoxicillin',
    dosage: '250mg',
    type: 'Tablets',
    usage: 'Antibiotic for bacterial infections.',
    sideEffects: 'Nausea, diarrhea, or mild rash.',
    manufacturer: 'WellCare Labs',
    icon: Icons.medication,
  ),
  MedicineInfo(
    name: 'Cetirizine',
    dosage: '10mg',
    type: 'Tablets',
    usage: 'Allergy symptom relief.',
    sideEffects: 'Drowsiness or dry mouth.',
    manufacturer: 'AllerGenix',
    icon: Icons.healing_outlined,
  ),
  MedicineInfo(
    name: 'Cough Syrup',
    dosage: '10ml',
    type: 'Syrup',
    usage: 'Relieves cough and sore throat.',
    sideEffects: 'Drowsiness or stomach upset.',
    manufacturer: 'Respira Health',
    icon: Icons.local_drink,
  ),
  MedicineInfo(
    name: 'Insulin Glargine',
    dosage: '100 IU/ml',
    type: 'Insulin',
    usage: 'Long-acting blood sugar control.',
    sideEffects: 'Low blood sugar or injection site irritation.',
    manufacturer: 'GlucoseCare',
    icon: Icons.opacity,
  ),
  MedicineInfo(
    name: 'Hydrocortisone',
    dosage: '1%',
    type: 'Ointment',
    usage: 'Reduces skin inflammation and itching.',
    sideEffects: 'Skin irritation with prolonged use.',
    manufacturer: 'Dermal Labs',
    icon: Icons.spa,
  ),
];

MedicineInfo? findMedicineExact(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return null;
  for (final medicine in kMedicines) {
    if (medicine.name.toLowerCase() == q) return medicine;
  }
  return null;
}

