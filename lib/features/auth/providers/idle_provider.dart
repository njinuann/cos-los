import 'dart:async';
import 'dart:ui';

class IdleService {
  Timer? _timer;
  VoidCallback? _onTimeout;

  void start(VoidCallback onTimeout) {
    _onTimeout = onTimeout;
    _restartTimer();
  }

  void reset() {
    _restartTimer();
  }

  void _restartTimer() {
    _timer?.cancel();
    _timer = Timer(const Duration(minutes: 30), () {
      _onTimeout?.call();
    });
  }

  void stop() {
    _timer?.cancel();
  }
}