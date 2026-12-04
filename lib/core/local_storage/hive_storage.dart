

import 'package:hive/hive.dart';

import '../utils/storage_service.dart';

class HiveStorageService implements StorageService  {
  final box = Hive.box('formBox');

  @override
  Future<void> saveData(String key, Map<String, dynamic> formData, int currentStep) async {
    await box.put('$key:currentStep', currentStep);
    await box.put('formData', formData);
  }

  @override
  Future<Map<String, String>> loadData(String key) async {
    return box.get('$key:formData', defaultValue: {}) as Map<String, String>;
  }

  @override
  Future<int> loadCurrentStep(String key) async {
    return box.get('$key:currentStep', defaultValue: 0) as int;
  }
  @override
  Future<void> clearCurrentData(String key) {
    // TODO: implement clearCurrentData
    throw UnimplementedError();
  }

  @override
  Future<void> clearAllData() async {
    await box.clear();
  }

  @override
  Future<List<Map<String, dynamic>>> loadMembersData(String key) {
    // TODO: implement loadMembersData
    throw UnimplementedError();
  }

  @override
  Future<List<String>> getAllKeys() {
    // TODO: implement getAllKeys
    throw UnimplementedError();
  }


}
