import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nawiriapp/core/themes/app_theme.dart';
import 'package:nawiriapp/features/version/models/version_check_result.dart';
import 'package:nawiriapp/features/version/provider/version_provider.dart';
import 'package:nawiriapp/helpers/custom_flat_button.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

class UpdateVersion extends StatefulWidget {

  String? currentVersion;

  UpdateVersion({super.key});

  @override
  State<UpdateVersion> createState() => _UpdateVersionState();
}

class _UpdateVersionState extends State<UpdateVersion> {
  String? currentVersion;

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      currentVersion = packageInfo.version;
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VersionProvider>();
    final version = provider.version!;

    return PopScope(
        canPop: false,
      child: Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Icon(
                  Icons.system_update,
                  size: 90,
                  color: Colors.blue,
                ),

                const SizedBox(height: 30),

                const Text(
                  "Update Required",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  version.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 30),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Current Version"),
                            Text(currentVersion!),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Latest Version"),
                            Text(version.versionNumber),
                          ],
                        ),

                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  child: CustomFlatButton(
                    icon: const Icon(Icons.download,color: Colors.white,),
                    color: AppTheme.primaryColor,
                    onPressed: provider.isDownloading
                        ? null
                        : () async {
                      await provider.downloadAndInstallAPK(
                          version.apkUrl);

                      if (context.mounted) {
                        Navigator.of(context).pop();
                      }
                    },
                    text: provider.isDownloading
                        ? 'Downloading...'
                        : 'Update Now',
                  ),
                ),

                const SizedBox(height: 20),

                if (provider.isDownloading) ...[
                  LinearProgressIndicator(
                    value: provider.progress,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "${(provider.progress * 100).toStringAsFixed(0)}%",
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }
}
