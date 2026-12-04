import 'package:nawiriapp/features/version/data/version_service.dart';
import 'package:nawiriapp/features/version/models/version_check_result.dart';

/*GHOSTED class VersionRepository {
  final VersionService versionService;

  VersionRepository({required this.versionService});

  Future<VersionCheckResult> checkVersion() async {
   final response = await versionService.checkVersion();
   print("response, $response");
   final data = response['data'] ?? {};
    return VersionCheckResult(
      updateRequired: response['success'] == false,
      versionNumber: data['versionNumber'].toString(),
      apkUrl: data['path'].toString(),
      message: response['message']?.toString() ?? '',
    );
  }

}*/

class VersionRepository {
  final VersionService versionService;

  VersionRepository({required this.versionService});

  Future<VersionCheckResult> checkVersion() async {
   final response = await versionService.checkVersion();
   //print("response, $response");
   //final data = response['data'] ?? {};
    return VersionCheckResult(
      updateRequired: false,
      versionNumber: "1.0.0",
      apkUrl: "APK.COM",
      message: "HELLO",
    );
  }

}