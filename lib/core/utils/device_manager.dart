import 'package:shared_preferences/shared_preferences.dart';


class DeviceIdManager {
  static String _deviceId = '';

  static Future<void> setDeviceId(String id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('deviceId', id);
  }

  static Future<void> fetchDeviceId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _deviceId = prefs.getString('deviceId') ?? '';
  }

  static String get deviceId {
    if (_deviceId.isEmpty) {
      fetchDeviceId().then((_) {});
    }
    return _deviceId;
  }

}