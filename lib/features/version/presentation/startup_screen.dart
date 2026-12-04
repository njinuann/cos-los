import 'package:flutter/material.dart';
import 'package:nawiriapp/features/version/presentation/update_version.dart';
import 'package:nawiriapp/features/version/provider/version_provider.dart';
import 'package:provider/provider.dart';

class StartupScreen extends StatefulWidget {
  const StartupScreen({super.key});

  @override
  State<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupScreen> {
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
   _initialize();
  }

  Future<void> _initialize() async {
    try {
      final provider = context.read<VersionProvider>();

      await provider.checkVersion();

      if (!mounted) return;

      final version = provider.version;

      if (version == null) {
        setState(() {
          error = 'Unable to verify application version.';
          loading = false;
        });
        return;
      }

      if (version.updateRequired) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => UpdateVersion(),
          ),
        );
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    } catch (e) {
      debugPrint('Startup initialization failed: $e');

      if (!mounted) return;

      setState(() {
        loading = false;
        error = 'Unable to connect to the server. Please try again.';
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: 60,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              error ?? 'An unexpected error occurred.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _initialize,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}