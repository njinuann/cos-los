// import 'package:flutter/material.dart';
// import 'package:vfr_field_officer/features/auth/data/auth_repository.dart';
// import 'package:vfr_field_officer/features/auth/data/auth_service.dart';
// import '../models/user.dart';
//
// class AuthProvider with ChangeNotifier {
//   final AuthRepository authRepository;
//
//   User? _user;
//   bool get isAuthenticated => _user != null; // Check if user is logged in
//
//   bool _isLoading = false;
//   String? _errorMessage;
//
//   AuthProvider({required this.authRepository});
//
//   User? get user => _user;
//   String? _token;
//   bool get isLoading => _isLoading;
//   String? get errorMessage => _errorMessage;
//
//   Future<void> login(String username, String password) async {
//     _isLoading = true;
//     _errorMessage = null;
//     notifyListeners();
//
//     try {
//       _user = (await authRepository.login(username, password)) as User?;
//     // propbably the saveToken logic will come here
//     } catch (e) {
//       _errorMessage = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
//
//   Future<void> logout() async {
//     _isLoading = true;
//     notifyListeners();
//
//     try {
//       await authRepository.logout();
//       _user = null; // Clear user session
//     } catch (e) {
//       _errorMessage = e.toString();
//     } finally {
//       _isLoading = false;
//       notifyListeners();
//     }
//   }
// }


import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:nawiriapp/core/local_storage/secure_storage.dart';
import 'package:nawiriapp/core/logger/logger.dart';
import 'package:nawiriapp/features/auth/data/auth_repository.dart';
import 'package:nawiriapp/features/auth/presentation/login.dart';
import 'package:provider/provider.dart';
import '../../../core/network/network_exceptions.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepository authRepository;
  final SecureStorage secureStorage;

  User? _user;
  String? _accessToken;
  String? _auditLogId;
  bool _isLoading = false;
  String? _errorMessage;

  AuthProvider({
    required this.authRepository,
    required this.secureStorage,
  }) {
    _loadAuthData();
  }

  // Getters
  User? get user => _user;
  String? get token => _accessToken;
  String? get auditLogId => _auditLogId;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _accessToken != null;
  String? get errorMessage => _errorMessage;

  Future<void> _loadAuthData() async {
    _accessToken = await secureStorage.getAccessToken();
    final userProfile = await secureStorage.getUserProfile();
    final userRole = await secureStorage.getRoles();

    if (_accessToken != null && userProfile != null) {
      notifyListeners();
    }
  }

  Future<void> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await authRepository.login(username, password);
      print('login response,$response');
    } catch (e) {
      String errorMessage;

      if (e is UnknownNetworkException) {
        try {
          final jsonStart = e.message.indexOf('{');
          if (jsonStart != -1) {
            final jsonStr = e.message.substring(jsonStart);
            final json = jsonDecode(jsonStr);
            errorMessage = json['message'] ?? e.message;
          } else {
            errorMessage = e.message;
          }
        } catch (_) {
          errorMessage = e.message;
        }
      } else if (e is ForbiddenException) {
        errorMessage = e.message;
      }else if(e is NetworkException){
        errorMessage = e.message;
      } else {
        errorMessage = e.toString();
      }

      logger.e("Error login: $e");

      _errorMessage = errorMessage;

      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout(BuildContext context) async {
    _isLoading = true;
    notifyListeners();
    final auditLogId = await secureStorage.getAuditLogId();
    logger.e(auditLogId);
    try {
      await authRepository.logout();
      await secureStorage.clearAll();
      // // Force clear local data
      await _clearLocalAuthData();
      // Navigate to login screen
      _navigateToLogin(context);
      // _postLogoutActions(context);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _clearLocalAuthData() async {
    await secureStorage.clearAll();
    _accessToken = null;
    _auditLogId = null;

    final token = await secureStorage.getAccessToken();
    if (token != null) {
      throw Exception('Failed to clear auth token');
    }
  }

  Future<String?> getUserProfile() async {
    return await secureStorage.getUserProfile();

  }

  void _navigateToLogin(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      '/login',
          (Route<dynamic> route) => false,
    );
  }

  Future<void> _postLogoutActions(BuildContext context) async {

    Navigator.of(context).pushNamedAndRemoveUntil(
        '/login',
          (Route<dynamic> route) => false,
    );
  }
}