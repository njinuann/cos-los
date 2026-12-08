import 'package:flutter/material.dart';

class AppColors {
  static const navy = Color(0xFF14286B); // header / primary button
  static const blue = Color(0xFF1E6FD9); // accent / step header
  static const blueLight = Color(0xFFEAF2FF);
  static const border = Color(0xFFD5DCE8);
  static const bg = Color(0xFFF6F8FC);
  static const textMuted = Color(0xFF6B7A90);
  static const required = Color(0xFFE53935);
}

const customerScreens = [
  "Personal Details",
  "Address Details",
  "Contact Information",
  "Identification Infomation",
  "Banking Relationship Information",
  "Customer Images",
  "Next Of Kin Details",
  "Collateral Information",
  "AML Information",
  "Additional Information"
];
const Map<String, Map<String, Map<String, List<String>>>> kLocations = {
  'Uganda': {
    'Kampala': {
      'Kampala Central': ['Nakasero', 'Kololo', 'Old Kampala'],
      'Makindye': ['Kibuye', 'Nsambya'],
    },
    'Wakiso': {
      'Entebbe': ['Kitoro', 'Katabi'],
      'Kira': ['Kireka', 'Bweyogerere'],
    },
  },
  'Kenya': {
    'Nairobi': {
      'Nairobi CBD': ['Central', 'Kilimani'],
      'Westlands': ['Parklands', 'Kangemi'],
    },
    'Kiambu': {
      'Thika': ['Township', 'Gatuanyaga'],
      'Ruiru': ['Biashara', 'Gitothua'],
    },
  },
};

const List<String> kBranches = [
  'Head Office',
  'Kampala Branch',
  'Nairobi Branch',
  'Thika Branch',
  'Entebbe Branch',
];

String? _country, _county, _town, _ward, _branch;
  final _postalCode = TextEditingController();
  final _postalAddress = TextEditingController();
  final _physicalAddress = TextEditingController();

  bool _saved = true;

  List<String> get _counties =>
      _country == null ? [] : kLocations[_country]!.keys.toList();
  List<String> get _towns => _county == null
      ? []
      : kLocations[_country]![_county]!.keys.toList();
  List<String> get _wards => _town == null
      ? []
      : kLocations[_country]![_county]![_town]!;

  String get _selectedLocation {
    final parts = [_ward, _town, _county, _country].whereType<String>();
    return parts.isEmpty ? 'Select your location above' : parts.join(', ');
  }

class ScreenTracker {
  /// private constructor
  int _formIndex = 0;
  ScreenTracker._();
  /// the one and only instance of this singleton
  static final instance = ScreenTracker._();
  setFormIndex(int index){
    _formIndex = index;
  }

  int getFormIndex(int index){
    return _formIndex;
  }
}