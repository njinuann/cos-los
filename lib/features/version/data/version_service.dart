import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:nawiriapp/core/network/api_client.dart';
import 'package:package_info_plus/package_info_plus.dart';

class VersionService {
  final ApiClient apiClient;
  final deviceInfoPlugin = DeviceInfoPlugin();

  VersionService({required this.apiClient});

  Future<Map<String, dynamic>> checkVersion() async {
    String? _deviceId = "Unknown";
    final packageInfo = await PackageInfo.fromPlatform();

    if(Platform.isAndroid) {
      _deviceId = "Android";
    }else if(Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      _deviceId =  iosInfo.identifierForVendor;
    }

    final response = await apiClient.post('/auth/identifyDevice', body: {
      'deviceId': _deviceId,
      'versionNumber': packageInfo.version,
    });
    return response;
  }

  /*MAGIK Future<String> checkVersion() async {
    String? _deviceId = "Unknown";
    final packageInfo = await PackageInfo.fromPlatform();

    if(Platform.isAndroid) {
      _deviceId = "Android";
    }else if(Platform.isIOS) {
      final iosInfo = await deviceInfoPlugin.iosInfo;
      _deviceId =  iosInfo.identifierForVendor;
    }
    /*GHOSTED 
    final response = await apiClient.post('/auth/identifyDevice', body: {
      'deviceId': _deviceId,
      'versionNumber': packageInfo.version,
    });
    return response;*/
    final response = "";
    return response;
  }*/
}