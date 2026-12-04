class VersionCheckResult {
  final bool updateRequired;
  final String versionNumber;
  final String apkUrl;
  final String message;

  VersionCheckResult({
    required this.updateRequired,
    required this.versionNumber,
    required this.apkUrl,
    required this.message,
  });

  factory VersionCheckResult.fromJson(Map<String ,dynamic> json , bool updateRequired){
    return VersionCheckResult(
        versionNumber: json['versionNumber'].toString(),
        apkUrl: json['path'].toString(),
        message: json['message']?.toString() ?? '',
        updateRequired: updateRequired,
    );
  }
}