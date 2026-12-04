abstract class StorageService {
  Future<void> saveData(String key, Map<String, dynamic> formData, int currentStep);
  Future<Map<String, dynamic>> loadData(String key);
  Future<List<Map<String, dynamic>>> loadMembersData(String key);
  Future<int> loadCurrentStep(String key);
  Future<void> clearCurrentData(String key);
  Future<void> clearAllData();
  Future<List<String>> getAllKeys();
}
