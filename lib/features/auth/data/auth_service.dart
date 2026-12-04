import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/core/encryption/encryption.dart';
import 'package:nawiriapp/core/logger/logger.dart';
import 'package:nawiriapp/core/network/api_client.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AuthService {
  final ApiClient apiClient;
  final deviceInfoPlugin = DeviceInfoPlugin();

  AuthService({required this.apiClient});

  Future<Map<String, dynamic>> login(String username, String password) async {

    print('inside login service: $username ,$password');

    String _deviceName = "Unknown";
    String? _deviceId = "Unknown";

    if(Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
       _deviceName = "${androidInfo.brand} ${androidInfo.model}";
       _deviceId =  androidInfo.id;
    }else if(Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      _deviceId =  iosInfo.identifierForVendor;
      _deviceName = iosInfo.name ?? "Unknown";
    }

    final response = await apiClient.post('/auth/login', body: {
      // 'username': EICrypt.encrypt(username.toUpperCase()),
      'username': username.toUpperCase(),
      'password': password,
      'deviceId': _deviceId,
      'deviceName': Platform.isAndroid ? _deviceName : Platform.isIOS ? _deviceName ?? "Unknown" : "Unknown",
      'deviceType': Platform.isAndroid ? "Android" : Platform.isIOS ? "IOS" : "Other",
    });

    print('response after: $response');
    // apiClient.secureStorage.saveAccessToken(token);
    return response;
  }

  Future<Map<String, dynamic>> mockLogin(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));

    if (username != "OFFICER" || password != "1234") {
      throw Exception("Invalid username or password");
    }

    return {
      'userId': 123456,
      'userName': 'Junior',
      'name': 'Balibonera',
      'sessionId': 'session_789012345',
      'token': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJ1c3JfMTIzNDU2Nzg5IiwibmFtZSI6IkpvaG4gRG9lIiwiaWF0IjoxNTE2MjM5MDIyLCJleHAiOjE1MTYyNDI2MjJ9.4Q5Y7X9zKvV8Lxq9J2W3R1T4E6D7C8B9A0S1D2F3G4H5',
      'auditLogId': 1254,
      'lastLoginTs': '2023-07-15T10:30:00Z',
      'roles': [
        {
          'buId': 1001,
          'buRoleId': 2001,
          'businessRoleId': 1276, // CREDIT OFFICER ID
          'businessRoleName': 'Credit Officer',
          'businessUnitName': 'Main Branch',
          'userRoleId': 3001,
        },
        {
          'buId': 1001,
          'buRoleId': 2002,
          'businessRoleId': 1277,
          'businessRoleName': 'Field Officer',
          'businessUnitName': 'Main Branch',
          'userRoleId': 3002,
        },
      ],
      'otherDetails': {
        'firstName': 'John',
        'lastName': 'Doe',
        'relOfficerPrefName': 'Johnny',
        'lockedFlag': 'N',
        'multiLoginFlag': 'Y',
        'lastLoginTs': '2023-07-15T10:30:00Z',
        'fullName': 'John Doe',
        'jobTitle': 'Field Officer',
        'businessUnitName': 'Main Branch',
        'businessUnitCode': 'MB-001',
        'businessUnitId': 1001,
        'processingDate': '2023-07-15T00:00:00Z',
        'loginDateTime': '2023-07-15T10:30:00Z',
        'sysUserId': 'SYS_123456',
      },
    };
  }

  Future<void> logout() async {
    apiClient.secureStorage.deleteAccessToken();
  }

  Future<void> resetPassword(String email) async {
    await apiClient.post('/auth/reset-password', body: {'email': email});
  }

  Future<Map<String, dynamic>> resentOTP(String username) async {
    print("logging inside resent otp $username");
    final response = await apiClient.post('/auth/resend-otp', body: {
      'username': username.toUpperCase(),

    });
    return response;
  }

  Future<Map<String, dynamic>> verifyOTP(String userName,String otp) async {

    String? _deviceId = "Unknown";

    if(Platform.isAndroid) {
      final androidInfo = await deviceInfoPlugin.androidInfo;
      _deviceId =  androidInfo.id;
    }else if(Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      _deviceId =  iosInfo.identifierForVendor;
    }

    final response = await apiClient.post('/auth/verify-otp', body: {
      "username":(userName.toUpperCase()),
      "otp": otp,
      "deviceId":_deviceId,
    });
    print('response after: $response');
     return response;
  }
}