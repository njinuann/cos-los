import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../network/api_client.dart';

// VERSION 2 MEMORY EFFECIENT
class AppConfigProvider with ChangeNotifier {
  Map<String, dynamic> _staticData = {};
  bool _isLoading = false;
  bool _hasError = false;
  DateTime? _lastUpdated;
  final ApiClient apiClient;

  AppConfigProvider({required this.apiClient});

  // Getters remain the same
  Map<String, dynamic> get staticData => Map.unmodifiable(_staticData);
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  DateTime? get lastUpdated => _lastUpdated;
  List<dynamic> get creditTypes => _staticData['credit-types'] ?? [];
  List<dynamic> get dropdownOptions => _staticData['dropdown-options'] ?? [];

  final ValueNotifier<double> loadingProgress = ValueNotifier(0.0);

  // Improved load method with memory management
  Future<void> loadStaticData({bool forceRefresh = false}) async {
    if (_isLoading) return;

    // Memory optimization: Clear existing data before loading new one
    _clearData();

    if (!forceRefresh && _lastUpdated != null &&
        DateTime.now().difference(_lastUpdated!) < const Duration(hours: 1)) {
      return;
    }

    _isLoading = true;
    loadingProgress.value = 0.0;
    notifyListeners();

    try {
      // Load data in chunks if possible (example with progress)
      // final responses = await Future.wait([
      //   _loadDataWithProgress("/credit-type"),
      //   _loadDataWithProgress("/drop-downs"),
      // ]);
      //
      // // Memory optimization: Process data before storing
      // _staticData = {
      //   "credit-types": _processData(responses[0]['data']),
      //   "dropdown-options": _processData(responses[1]['data']),
      // };

      final response1 = await _loadDataWithProgress("/credit-type");
      final response2 = await _loadDataWithProgress("/drop-downs");

      // logger.w(response2);

      // Memory optimization: Process data before storing
      _staticData = {
        "credit-types": _processData(response1['data']),
        "dropdown-options": _processData(response2['data']),
      };

      _lastUpdated = DateTime.now();
      _hasError = false;

      debugPrint('Data loaded successfully - Credit Types: ${creditTypes.length}, Dropdowns: ${dropdownOptions.length}');
    } catch (e) {
      _hasError = true;
      _staticData = {}; // Clear potentially corrupted data
      debugPrint('Error loading static data: $e');
      if (_staticData.isEmpty) rethrow;
    } finally {
      _isLoading = false;
      loadingProgress.value = 1.0;
      notifyListeners();
    }
  }

  // Helper method to clear data
  void _clearData() {
    _staticData.clear();
  }

  List<dynamic> _processData(List<dynamic> rawData) {
    return rawData.toList();
  }

  // Helper method for progress tracking
  Future<dynamic> _loadDataWithProgress(String endpoint) async {
    final response = await apiClient.getWith60timeout(endpoint);
    loadingProgress.value += 0.5; // Update progress (adjust as needed)
    return response;
  }

  Future<void> refreshData() => loadStaticData(forceRefresh: true);

  @override
  void dispose() {
    _clearData();
    loadingProgress.dispose();
    super.dispose();
  }
}