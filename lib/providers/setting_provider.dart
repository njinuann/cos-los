// lib/core/providers/config_provider.dart
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import '../core/local_storage/secure_storage.dart';

class ConfigProvider with ChangeNotifier {
  final Logger logger = Logger();
  final SecureStorage secureStorage;

  // Default configuration values
  static const Map<String, dynamic> _defaultCurrency = {
    'id': 646,
    'code': 'KES',
    'name': 'Kenyan Shilling',
    'symbol': 'KES',
    'decimal_places': 0,
  };

  static const Map<String, dynamic> _defaultLanguage = {
    'id': 1,
    'code': 'en',
    'name': 'English',
  };

  static const Map<String, dynamic> _defaultCountry = {
    'id': 668,
    'code': 'KEN',
    'name': 'Kenya',
    'phoneCode': '+254 ',
  };

  Map<String, dynamic> _currentCurrency = _defaultCurrency;
  Map<String, dynamic> _currentLanguage = _defaultLanguage;
  Map<String, dynamic> _currentCountry = _defaultCountry;
  bool _isOnline = true;

  ConfigProvider({required this.secureStorage});

  Map<String, dynamic> get currentCurrency => _currentCurrency;
  Map<String, dynamic> get currentLanguage => _currentLanguage;
  Map<String, dynamic> get currentCountry => _defaultCountry;
  bool get isOnline => _isOnline;

  String get currencyCode => _currentCurrency['code'] ?? 'KES';
  String get currencySymbol => _currentCurrency['symbol'] ?? '';
  int get decimalPlaces => _currentCurrency['decimal_places'] ?? 0;
  String get languageCode => _currentLanguage['code'] ?? 'en';
  String get countryName => _currentCountry['name'] ?? 'Kenya';
  String get countryPhoneCode => _currentCountry['phoneCode'] ?? '+254';

  Future<void> initialize() async {
    try {
      // Load currency
      final currency = await secureStorage.getCurrency();
      _currentCurrency = currency ?? _defaultCurrency;

      // Load language
      final language = await secureStorage.getLanguage();
      _currentLanguage = language ?? _defaultLanguage;

      // Load country
      final country = await secureStorage.getCountry();
      _currentCountry = country ?? _defaultCountry;

      // Load connection status
      _isOnline = await secureStorage.getConnectionStatus();

      logger.d("Configuration initialized");
      notifyListeners();
    } catch (e) {
      logger.e("Error initializing configuration: $e");
    }
  }

  Future<void> setCurrency(Map<String, dynamic> currency) async {
    try {
      await secureStorage.saveCurrency(currency);
      _currentCurrency = currency;
      notifyListeners();
      logger.d("Currency updated to: $currency");
    } catch (e) {
      logger.e("Error saving currency: $e");
    }
  }

  Future<void> setLanguage(Map<String, dynamic> language) async {
    try {
      await secureStorage.saveLanguage(language);
      _currentLanguage = language;
      notifyListeners();
      logger.d("Language updated to: $language");
    } catch (e) {
      logger.e("Error saving language: $e");
    }
  }

  Future<void> setConnectionStatus(bool isOnline) async {
    try {
      await secureStorage.saveConnectionStatus(isOnline);
      _isOnline = isOnline;
      notifyListeners();
      logger.d("Connection status updated to: $isOnline");
    } catch (e) {
      logger.e("Error saving connection status: $e");
    }
  }

  // Static list of available currencies
  List<Map<String, dynamic>> getAvailableCurrencies() {
    return [
      _defaultCurrency,
      {
        'id': 671,
        'code': 'USD',
        'name': 'US Dollar',
        'symbol': '\$',
        'decimal_places': 2,
      }
    ];
  }

  // Static list of available languages
  List<Map<String, dynamic>> getAvailableLanguages() {
    return [
      _defaultLanguage,
      {'id': 2, 'code': 'fr', 'name': 'French'},
      {'id': 3, 'code': 'rw', 'name': 'Kinyarwanda'},
    ];
  }
}