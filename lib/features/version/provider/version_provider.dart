import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:nawiriapp/core/network/network_exceptions.dart';
import 'package:nawiriapp/features/version/data/version_repository.dart';
import 'package:nawiriapp/features/version/models/version_check_result.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class VersionProvider extends ChangeNotifier {
  final VersionRepository versionRepository;
  String? _error;
  bool _loading = false;

  VersionProvider({required this.versionRepository});

  VersionCheckResult? _version;
  String? get error => _error;
  bool get loading => _loading;
  bool isDownloading = false;

  double progress = 0;

  VersionCheckResult? get version => _version;

  Future<void> checkVersion() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _version = await versionRepository.checkVersion();
    }catch(e){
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

      _loading = false;
      _error = errorMessage;
      rethrow;

    } finally {
      _loading = false;
  notifyListeners();
  }

}

  Future<void> downloadAndInstallAPK(String url) async {
    if (isDownloading) return;

    isDownloading = true;
    progress = 0;
    notifyListeners();

    try {
      Directory? tempDir = await getExternalStorageDirectory();
      String localPath = '${tempDir!.path}/update.apk';

      Dio dio = Dio();
      print("Downloading APK...");
      await dio.download(
        url,
        localPath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            progress = received / total;
            notifyListeners();
          }
        },
      );

      File apkFile = File(localPath);
      if (await apkFile.exists()) {
        await OpenFilex.open(localPath);
      } else {
        print("APK file not found.");
      }
    } catch (e) {
      print("Error during update: $e");
    }finally {
      isDownloading = false;
      notifyListeners();
    }
  }

}