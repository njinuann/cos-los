import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

// ───────────── model ─────────────
/// A single dropdown option. Works with any {code, name} list from the API.
class LookupItem {
  final String code;
  final String name;
  const LookupItem({required this.code, required this.name});

  // Adjust the keys if your API uses different names.
  factory LookupItem.fromJson(Map<String, dynamic> j) => LookupItem(
    code: j['code'].toString(),
    name: j['name'].toString(),
  );

  // CustomDropdown displays toString() by default.
  @override
  String toString() => name;

  @override
  bool operator ==(Object other) => other is LookupItem && other.code == code;

  @override
  int get hashCode => code.hashCode;
}

// ───────────── error ─────────────
class DropdownException implements Exception {
  final String message;
  final Uri uri;
  final int? statusCode;
  const DropdownException(this.message, this.uri, [this.statusCode]);

  @override
  String toString() =>
      'DropdownException: $message — $uri${statusCode != null ? ' ($statusCode)' : ''}';
}

// ───────────── service ─────────────
/// Universal loader for dropdown data.
///
/// Set once at app start (e.g. in main()):
///   CustomDropdownService.baseUrl = 'http://10.0.2.2:8080/los/api/v1/auth';
///   CustomDropdownService.defaultHeaders['Authorization'] = 'Bearer $token';
///
/// Examples:
///   // plain {code,name} list
///   final counties = await CustomDropdownService.fetchItems(
///       'locations/counties', query: {'countryCode': 'KE'});
///
///   // any list of your own model
///   final branches = await CustomDropdownService.fetchList<Branch>(
///       'branches', Branch.fromJson, useCache: true);
///
///   // a whole object (e.g. one response holding many lists)
///   final lookups = await CustomDropdownService.fetch<Lookups>(
///       'lookups', (j) => Lookups.fromJson(j as Map<String, dynamic>),
///       useCache: true);
class CustomDropdownService {
  CustomDropdownService._(); // static-only

  /// Base URL. Paths passed to fetch* are appended to it.
  /// A path starting with http:// or https:// is used as-is.
  static String baseUrl = 'http://10.0.2.2:8080/los/api/v1/auth';

  static Duration timeout = const Duration(seconds: 15);

  /// Sent with every request. Add auth tokens here.
  static final Map<String, String> defaultHeaders = {
    'Accept': 'application/json',
  };

  static final Map<String, Future<dynamic>> _cache = {};

  /// Fetches [path] and converts the decoded JSON with [parser].
  /// With [useCache], identical requests (same URL + query) are fetched once;
  /// failed requests are never cached.
  static Future<T> fetch<T>(

      String path,
      T Function(dynamic json) parser, {
        Map<String, String>? query,
        Map<String, String>? headers,
        bool useCache = false,
      }) async {
    final uri = _buildUri(path, query);
    final key = uri.toString();

    if (useCache && _cache.containsKey(key)) {
      return await (_cache[key]! as Future<T>);
    }

    final future = _get(uri, headers).then(parser);
    if (useCache) _cache[key] = future;

    try {
      return await future;
    } catch (_) {
      _cache.remove(key);
      rethrow;
    }
  }

  /// Fetches a JSON array and maps each element with [fromJson].
  static Future<List<T>> fetchList<T>(
      String path,
      T Function(Map<String, dynamic> json) fromJson, {
        Map<String, String>? query,
        Map<String, String>? headers,
        bool useCache = false,
      }) {
    return fetch<List<T>>(
      path,
          (json) => (json as List)
          .map((e) => fromJson(e as Map<String, dynamic>))
          .toList(),
      query: query,
      headers: headers,
      useCache: useCache,
    );
  }

  /// Shortcut for the common {code, name} list.
  static Future<List<LookupItem>> fetchItems(
      String path, {
        Map<String, String>? query,
        Map<String, String>? headers,
        bool useCache = false,
      }) {
    return fetchList<LookupItem>(path, LookupItem.fromJson,
        query: query, headers: headers, useCache: useCache);
  }

  /// Clears one cached URL (pass the same path/query), or everything.
  static void clearCache([String? path, Map<String, String>? query]) {
    if (path == null) {
      _cache.clear();
    } else {
      _cache.remove(_buildUri(path, query).toString());
    }
  }

  // ───────────── internals ─────────────
  static Uri _buildUri(String path, Map<String, String>? query) {
    final isAbsolute = path.startsWith('http://') || path.startsWith('https://');
    final base = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final clean = path.startsWith('/') ? path.substring(1) : path;
    final uri = Uri.parse(isAbsolute ? path : '$base/$clean');
    return (query == null || query.isEmpty)
        ? uri
        : uri.replace(queryParameters: {...uri.queryParameters, ...query});
  }

  static Future<dynamic> _get(Uri uri, Map<String, String>? headers) async {
    final http.Response res;
    try {
      res = await http
          .get(uri, headers: {...defaultHeaders, ...?headers})
          .timeout(timeout);
    } on TimeoutException {
      throw DropdownException('Request timed out', uri);
    } catch (e) {
      throw DropdownException('Network error: $e', uri);
    }

    if (res.statusCode != 200) {
      throw DropdownException('Failed to load dropdown', uri, res.statusCode);
    }

    try {
      // Decode bytes as UTF-8 so accented names display correctly.
      return jsonDecode(utf8.decode(res.bodyBytes));
    } catch (_) {
      throw DropdownException('Invalid JSON response', uri, res.statusCode);
    }
  }
}