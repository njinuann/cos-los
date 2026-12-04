import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/storage_service.dart';

class SharedPreferencesStorageService implements StorageService {

  // String _getStorageKey(String formType, String key) {
  //   return '$formType:$key';
  // }

  // Save data for a specific form type
  // Future<void> saveFormData(String formType, Map<String, dynamic> formData, int currentStep) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setInt(_getStorageKey(formType, 'currentStep'), currentStep);
  //   await prefs.setString(_getStorageKey(formType, 'formData'), jsonEncode(formData));
  // }

  @override
  Future<void> saveData(String key, Map<String, dynamic> formData, int currentStep) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$key:currentStep', currentStep);
    await prefs.setString('$key:formData', jsonEncode(formData)); // Store as JSON string
  }

  @override
  Future<Map<String, dynamic>> loadData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    String formDataString = prefs.getString('$key:formData') ?? '{}';

    try {
      // Decode JSON string to Map<String, dynamic>
      final Map<String, dynamic> decodedData = jsonDecode(formDataString);
      return decodedData;
    } catch (e) {
      print('Error decoding formData: $e');
      return {}; // Return an empty map in case of error
    }
  }

  @override
  Future<int> loadCurrentStep(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('$key:currentStep') ?? 0;
  }

  @override
  Future<void> clearCurrentData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$key:currentStep');
    await prefs.remove('$key:formData');
  }

  @override
  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  @override
  Future<List<Map<String, dynamic>>> loadMembersData(String key) {
    // TODO: implement loadMembersData
    throw UnimplementedError();
  }

  @override
  Future<List<String>> getAllKeys() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getKeys().toList();
  }
}
