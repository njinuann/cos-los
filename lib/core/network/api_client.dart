import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:nawiriapp/core/network/network_exceptions.dart';
import 'package:nawiriapp/main.dart';

import '../local_storage/secure_storage.dart';

class ApiClient {
  final String baseUrl;
  final http.Client client;
  final SecureStorage secureStorage;

  ApiClient({required this.baseUrl, required this.client, required this.secureStorage});

  Future<Map<String, dynamic>> get_old(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    return _performRequest(() async {
      final headers = await _getAuthHeaders();
      return client.get(url, headers: headers).timeout(const Duration(seconds: 30));
    });
  }

  Future<Map<String, dynamic>> get(String endpoint, {Map<String, dynamic>? params}) async {
    print('inside get service, whats the endpoint :$baseUrl$endpoint');


    Uri url = Uri.parse('$baseUrl$endpoint');

    if (params != null && params.isNotEmpty) {
      url = url.replace(queryParameters: params.map((key, value) => MapEntry(key, value.toString())));
    }
    print("NEW URL: ${url}");
    return _performRequest(() async {
      final headers = await _getAuthHeaders();
      return client.get(url, headers: headers).timeout(const Duration(seconds: 30));
    });
  }

  Future<Map<String, dynamic>> getWith60timeout(String endpoint, {Map<String, dynamic>? params}) async {
    Uri url = Uri.parse('$baseUrl$endpoint');

    if (params != null && params.isNotEmpty) {
      url = url.replace(queryParameters: params.map((key, value) => MapEntry(key, value.toString())));
    }

    return _performRequest(() async {
      final headers = await _getAuthHeaders();
      return client.get(url, headers: headers).timeout(const Duration(seconds: 60));
    });
  }

  Future<Map<String, dynamic>> post(String endpoint, {Map<String, dynamic>? body}) async {

    print('inside post service, whats the endpoint :$baseUrl$endpoint');

    print('body :$body');

    final url = Uri.parse('$baseUrl$endpoint');
    print('Newbody :$body');
    return _performRequest(() async {
      final headers = await _getAuthHeaders();
      return client.post(url, body: json.encode(body), headers: headers).timeout(const Duration(seconds: 60));
    });
  }

  Future<Map<String, dynamic>> postMultipart(String endpoint, {
    required PlatformFile file,
    Map<String, String>? fields,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    return _performRequest(() async {
      var request = http.MultipartRequest("POST", url);

      final headers = await _getAuthHeaders();
      request.headers.addAll(headers);

      if (fields != null) {
        request.fields.addAll(fields);
      }

      if (file.bytes != null) {
        print("Uploading file: ${file.name} (${file.bytes!.length} bytes)");
        request.files.add(http.MultipartFile.fromBytes('file', file.bytes!, filename: file.name));
      } else if (file.path != null) {
        request.files.add(await http.MultipartFile.fromPath('file', file.path!));
      }

      // Send request and get response
      var streamedResponse = await request.send();

      return http.Response.fromStream(streamedResponse);

    });
  }

  Future<Map<String, dynamic>> _performRequest(Future<http.Response> Function() requestFunction) async {
    try {
      final response = await requestFunction();
      return _processResponse(response);
    } on UnauthorizedException catch (_) {
      await refreshAccessToken(); // Refresh token on 401
      final response = await requestFunction(); // Retry request with new token
      return _processResponse(response);
    } on TimeoutException catch (e) {
      throw TimeoutException('Request Timeout: $e');
    } on SocketException catch (e) {
      throw NoInternetException('No internet connection. Connect to Internet and retry. $e');
    } catch (e) {
      throw UnknownNetworkException('Unknown Error: $baseUrl ${e.toString()}');
    }
  }

  // Method to retrieve authorization headers
  Future<Map<String, String>> _getAuthHeaders() async {
    final token = await secureStorage.getAccessToken();
    print("bearer token is: $token");
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // method to process and handle HTTP responses
  Map<String, dynamic> _processResponse(http.Response response){
    if (response.statusCode == 200) {
      return _handleResponse(response);
    } else if (response.statusCode == 400) {
      throw BadRequestException('Bad Request: ${response.body}');
    } else if (response.statusCode == 401) {
      throw UnauthorizedException('Unauthorized: ${response.body}');
    }else if(response.statusCode == 404){
      throw NotFoundException('Not Found: ${response.body}');
    } else if (response.statusCode == 403) {
      throw ForbiddenException('Forbidden: ${response.body}');
    } else if (response.statusCode >= 500 && response.statusCode <= 599) {
      throw ServerException('Server Error: ${response.body}', statusCode: response.statusCode);
    } else {
      throw NetworkException('Unknown Error: ${response.body}');
    }
  }

  // Method to handle the response from the server
  Map<String, dynamic> _handleResponse(http.Response response) {
    try {
      final decoded = json.decode(response.body);
      return decoded is Map<String, dynamic> ? decoded : {};
    } catch (e) {
      throw UnknownNetworkException('Error decoding response: $e');
    }
  }

  // Refresh token logic
  Future<void> refreshAccessToken() async {
    final refreshToken = await secureStorage.getRefreshToken();
    await secureStorage.clearAll();
    navigatorKey.currentState?.pushNamedAndRemoveUntil(
      '/login',
          (route) => false,
    );

    // try {
    //   final url = Uri.parse('$baseUrl/auth/refresh');
    //   final response = await client.post(
    //     url,
    //     body: json.encode({'refreshToken': refreshToken}),
    //     headers: {'Content-Type': 'application/json'},
    //   );
    //
    //   if (response.statusCode == 200) {
    //     final data = json.decode(response.body);
    //     final newAccessToken = data['accessToken'];
    //     if (newAccessToken != null) {
    //       await secureStorage.saveAccessToken(newAccessToken);
    //     } else {
    //       throw UnauthorizedException('Failed to refresh access token.');
    //     }
    //   } else {
    //     throw UnauthorizedException('Failed to refresh access token. ${response.body}');
    //   }
    // } catch (e) {
    //   throw NetworkException('Error refreshing token: $e');
    // }
  }

  // Get the IP address
  Future<String> getExternalIP() async {
    try {
      final response = await http.get(Uri.parse('https://api.ipify.org?format=json'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['ip'] ?? 'Unknown';
      }
      return 'Error: ${response.statusCode}';
    } catch (e) {
      return 'Error: $e';
    }
  }

  Future<String> getExternalIP2() async {
    try {
      final response = await http.get(Uri.parse('https://ifconfig.me/ip'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data ?? 'Unknown';
      }
      return 'Error: ${response.statusCode}';
    } catch (e) {
      return 'Error: $e';
    }
  }
}
