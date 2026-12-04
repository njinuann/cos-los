import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../constants/Constants.dart';
import '../models/api_response/customer_creation_response.dart';
import 'utils.dart';

class ApiService {
  static Future<void> _sendLogToServer(String exceptionContent) async {
    try {
      await http.post(
        Uri.parse(Constants.url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          Constants.OPERATION: Constants.LOG_ANDROID_EXCEPTION,
          Constants.FIREBASE_DEVICE_TOKEN: '0',
          Constants.DEVICE_ID: getDeviceIdSync(),
          Constants.TRAN_ID: DateTime.now().millisecondsSinceEpoch.toString(),
          'EXCEPTION': exceptionContent,
        }),
      );
    } catch (_) {}
  }

  static CustomerCreationResponse _response({
    required String code,
    required String message,
  }) {
    return CustomerCreationResponse(
      responseCode: code,
      agentId: '',
      operation: Constants.DO_CUSTOMER_CREATION,
      responseMsg: message,
      deviceId: '',
    );
  }

  Future<CustomerCreationResponse> doCustomerCreation(
      String customerDataRequest) async {
    try {
      final response = await http
          .post(
            Uri.parse(Constants.url),
            headers: {
              'Content-Type': 'application/json',
              'Connection': 'keep-alive',
              'Keep-Alive': 'timeout=120, max=1000'
            },
            body: customerDataRequest,
          )
          .timeout(const Duration(seconds: 60));

      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }

      final body = response.body.trim();
      if (body.isEmpty || !body.startsWith('{')) {
        _sendLogToServer(
          'Invalid response body | statusCode: ${response.statusCode} | body length: ${response.body.length}',
        );
        return _response(
          code: '422',
          message: 'Invalid response from server',
        );
      }

      try {
        final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
        return CustomerCreationResponse.fromJson(jsonResponse);
      } on FormatException catch (e) {
        final snippet = response.body.length > 500
            ? '${response.body.substring(0, 500)}...'
            : response.body;
        _sendLogToServer('Parse error: $e | body: $snippet');
        return _response(
          code: '422',
          message: 'Invalid response format',
        );
      } on TypeError catch (e) {
        final snippet = response.body.length > 500
            ? '${response.body.substring(0, 500)}...'
            : response.body;
        _sendLogToServer('Parse type error: $e | body: $snippet');
        return _response(
          code: '422',
          message: 'Invalid response format',
        );
      }
    } on TimeoutException {
      return _response(
        code: '408',
        message: 'Request timed out. Please try again',
      );
      // throw Exception('Request timeout');
    } catch (e) {
      _sendLogToServer('Customer creation failed: $e');
      return _response(
        code: '500',
        message: 'Failed to create customer: $e',
      );
      // throw Exception('Failed to create customer: $e');
    }
  }
}
