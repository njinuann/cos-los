import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static final SecureStorage _instance = SecureStorage._internal();
  factory SecureStorage() => _instance;
  SecureStorage._internal();

  // Secure storage instance
  final _storage = const FlutterSecureStorage();

  // Keys for the stored data
  static const _auditLogIdKey = 'auditLogId';
  static const _accessTokenKey = 'accessToken';
  static const _refreshTokenKey = 'refreshToken';
  static const _userProfileKey = 'userProfile';
  static const _roles = 'roles';
  static const _permissions = 'permissions';

  // Configuration keys
  static const _currentCurrencyKey = 'current_currency';
  static const _currentLanguageKey = 'current_language';
  static const _connectionStatusKey = 'connection_status';
  static const _currentCountryKey = 'current_country';

  // Store access auditLogId
  // Future<void> saveAuditLogId(String auditLogId) async {
  //   await _storage.write(key: _auditLogIdKey, value: auditLogId);
  // }
  //
  // // Retrieve access auditLogId
  // Future<String?> getAuditLogId() async {
  //   return await _storage.read(key: _auditLogIdKey);
  // }

  // Store audit log ID
  Future<void> saveAuditLogId(int auditLogId) async {
    await _storage.write(
      key: _auditLogIdKey,
      value: auditLogId.toString(),
    );
  }

// Retrieve audit log ID
  Future<int?> getAuditLogId() async {
    final value = await _storage.read(key: _auditLogIdKey);

    if (value == null) {
      return null;
    }

    return int.tryParse(value);
  }

  // Store access roles
  Future<void> saveRoles(List<String> roles) async {
    await _storage.write(key: _roles, value: jsonEncode(roles));
  }

  // Retrieve access roles
  Future<List<String>> getRoles() async {
    final value = await _storage.read(key: _roles);

    if (value == null) {
      return [];
    }

    return List<String>.from(jsonDecode(value));
  }

  // Store access roles
  Future<void> savePermissions(List<String> permissions) async {
    await _storage.write(key: _permissions, value: jsonEncode(permissions));
  }

  // Retrieve access roles
  Future<List<String>> getPermissions() async {
    final value = await _storage.read(key: _permissions);

    if (value == null) {
      return [];
    }

    return List<String>.from(jsonDecode(value));
  }

  // Delete access auditLogId
  Future<void> deleteAuditLogId() async {
    await _storage.delete(key: _auditLogIdKey);
  }

  // Store access token
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
  }

  // Retrieve access token
  Future<String?> getAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  // Delete access token
  Future<void> deleteAccessToken() async {
    await _storage.delete(key: _accessTokenKey);
  }

  // Store refresh token
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: _refreshTokenKey, value: token);
  }

  // Retrieve refresh token
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  // Delete refresh token
  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: _refreshTokenKey);
  }

  // Store user profile data (JSON string)
  Future<void> saveUserProfile(String profileJson) async {
    await _storage.write(key: _userProfileKey, value: profileJson);
  }

  // Retrieve user profile data
  Future<String?> getUserProfile() async {
    return await _storage.read(key: _userProfileKey);
  }

  // Configuration methods
  Future<void> saveCurrency(Map<String, dynamic> currency) async =>
      await _storage.write(key: _currentCurrencyKey, value: jsonEncode(currency));

  Future<Map<String, dynamic>?> getCurrency() async {
    final currencyJson = await _storage.read(key: _currentCurrencyKey);
    return currencyJson != null ? Map<String, dynamic>.from(jsonDecode(currencyJson)) : null;
  }

  Future<void> saveLanguage(Map<String, dynamic> language) async =>
      await _storage.write(key: _currentLanguageKey, value: jsonEncode(language));

  Future<Map<String, dynamic>?> getLanguage() async {
    final languageJson = await _storage.read(key: _currentLanguageKey);
    return languageJson != null ? Map<String, dynamic>.from(jsonDecode(languageJson)) : null;
  }

  Future<Map<String, dynamic>?> getCountry() async {
    final countryJson = await _storage.read(key: _currentCountryKey);
    return countryJson != null ? Map<String, dynamic>.from(jsonDecode(countryJson)) : null;
  }

  Future<void> saveConnectionStatus(bool isOnline) async =>
      await _storage.write(key: _connectionStatusKey, value: isOnline.toString());

  Future<bool> getConnectionStatus() async {
    final status = await _storage.read(key: _connectionStatusKey);
    return status != 'false';
  }

  // General methods
  Future<void> clearAll() async => await _storage.deleteAll();
}
