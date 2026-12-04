import 'package:flutter/cupertino.dart';
import 'package:logger/logger.dart';
import 'package:nawiriapp/core/local_storage/secure_storage.dart';
import 'package:nawiriapp/core/logger/logger.dart';
import 'package:nawiriapp/features/auth/data/auth_service.dart';
import 'package:nawiriapp/features/auth/models/user.dart';

class AuthRepository {
  final AuthService service;
  final SecureStorage secureStorage;

  AuthRepository({required this.service, required this.secureStorage, });

  Future<String> login(String userName, String password) async {
    final response = await service.login(userName, password);
    final message = response['message']?.toString() ?? '';

    secureStorage.saveUserProfile(userName);
    return message;
  }

  Future<void> logout() async {
    try {
      await service.logout();
    } catch (e) {
      debugPrint('Simulated logout error (expected): $e');
    }
  }

  Future<void> resetPassword(String username) async {
    await service.resetPassword(username);
  }

  Future<bool> verifyOTP(String username,String otp) async {
    final response = await service.verifyOTP(username,otp);
    logger.d('Login response: $response');

    final token = response['token'] ?? '';
    final userName = response['username'] ?? '';
    final cbsUserId = response['cbsUserId'] ?? '';
    final roles = List<String>.from(response['roles'] ?? []);
    final permissions = List<String>.from(response['permissions'] ?? []);

    await  secureStorage.saveAccessToken(token);
    await  secureStorage.saveUserProfile(userName);
    await  secureStorage.saveAuditLogId(cbsUserId);
    await  secureStorage.saveRoles(roles);
    await  secureStorage.savePermissions(permissions);
    return true;
  }

  Future<String> resendOTP(String username) async {
    final response = await service.resentOTP(username);
    print('Response: $response');
    final userName = response['username'] ?? '';
    final message = response['message'] ?? '';
    secureStorage.saveUserProfile(userName);
    return message;
  }
}
