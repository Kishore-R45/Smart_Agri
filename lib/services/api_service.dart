import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';

class ApiService {

  static final String baseUrl = '${getBaseUrl()}api';
  static const Duration timeoutDuration = Duration(seconds: 30);
  static String getBaseUrl() {
  if (kIsWeb) {
    return 'http://localhost:8000/'; // For web
  } else if (Platform.isAndroid) {
    return 'http://10.0.2.2:8000/'; // For Android emulator
  } else {
    return 'http://localhost:8000/'; // For iOS/desktop
  }
  }

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (kDebugMode) {
      print('API Response Status: ${response.statusCode}');
      print('API Response Body: ${response.body}');
    }

    try {
      final responseBody = json.decode(response.body);
      
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return {
          'success': true,
          'data': responseBody,
          'statusCode': response.statusCode,
        };
      } else {
        return {
          'success': false,
          'error': responseBody['error'] ?? responseBody['details'] ?? 'Unknown error occurred',
          'details': responseBody,
          'statusCode': response.statusCode,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': 'Failed to parse response: $e',
        'statusCode': response.statusCode,
      };
    }
  }

  // Get headers for requests
  static Map<String, String> _getHeaders() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  // HTTP GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      if (kDebugMode) {
        print('🌐 GET Request: $baseUrl/$endpoint');
      }

      final headers = _getHeaders();
      final response = await http.get(
        Uri.parse('$baseUrl/$endpoint'),
        headers: headers,
      ).timeout(timeoutDuration);

      return _handleResponse(response);
    } on SocketException {
      return {
        'success': false,
        'error': 'No internet connection. Please check your network.',
      };
    } on http.ClientException {
      return {
        'success': false,
        'error': 'Server not reachable. Please try again later.',
      };
    } on FormatException {
      return {
        'success': false,
        'error': 'Invalid response format from server.',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Unexpected error occurred: $e',
      };
    }
  }

  // HTTP POST request
  static Future<Map<String, dynamic>> post(String endpoint, dynamic data) async {
    try {
      if (kDebugMode) {
        print('🌐 POST Request: $baseUrl/$endpoint');
        print('📦 Request Data: $data');
      }

      final headers = _getHeaders();
      final response = await http.post(
        Uri.parse('$baseUrl/$endpoint'),
        headers: headers,
        body: json.encode(data),
      ).timeout(timeoutDuration);

      return _handleResponse(response);
    } on SocketException {
      return {
        'success': false,
        'error': 'No internet connection. Please check your network.',
      };
    } on http.ClientException {
      return {
        'success': false,
        'error': 'Server not reachable. Please try again later.',
      };
    } on FormatException {
      return {
        'success': false,
        'error': 'Invalid response format from server.',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Unexpected error occurred: $e',
      };
    }
  }

  // HTTP PUT request
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    try {
      if (kDebugMode) {
        print('🌐 PUT Request: $baseUrl/$endpoint');
        print('📦 Request Data: $data');
      }

      final headers = _getHeaders();
      final response = await http.put(
        Uri.parse('$baseUrl/$endpoint'),
        headers: headers,
        body: json.encode(data),
      ).timeout(timeoutDuration);

      return _handleResponse(response);
    } on SocketException {
      return {
        'success': false,
        'error': 'No internet connection. Please check your network.',
      };
    } on http.ClientException {
      return {
        'success': false,
        'error': 'Server not reachable. Please try again later.',
      };
    } on FormatException {
      return {
        'success': false,
        'error': 'Invalid response format from server.',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Unexpected error occurred: $e',
      };
    }
  }

  // HTTP DELETE request
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      if (kDebugMode) {
        print('🌐 DELETE Request: $baseUrl/$endpoint');
      }

      final headers = _getHeaders();
      final response = await http.delete(
        Uri.parse('$baseUrl/$endpoint'),
        headers: headers,
      ).timeout(timeoutDuration);

      return _handleResponse(response);
    } on SocketException {
      return {
        'success': false,
        'error': 'No internet connection. Please check your network.',
      };
    } on http.ClientException {
      return {
        'success': false,
        'error': 'Server not reachable. Please try again later.',
      };
    } on FormatException {
      return {
        'success': false,
        'error': 'Invalid response format from server.',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Unexpected error occurred: $e',
      };
    }
  }

  // HTTP PATCH request
  static Future<Map<String, dynamic>> patch(String endpoint, dynamic data) async {
    try {
      if (kDebugMode) {
        print('🌐 PATCH Request: $baseUrl/$endpoint');
        print('📦 Request Data: $data');
      }

      final headers = _getHeaders();
      final response = await http.patch(
        Uri.parse('$baseUrl/$endpoint'),
        headers: headers,
        body: json.encode(data),
      ).timeout(timeoutDuration);

      return _handleResponse(response);
    } on SocketException {
      return {
        'success': false,
        'error': 'No internet connection. Please check your network.',
      };
    } on http.ClientException {
      return {
        'success': false,
        'error': 'Server not reachable. Please try again later.',
      };
    } on FormatException {
      return {
        'success': false,
        'error': 'Invalid response format from server.',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Unexpected error occurred: $e',
      };
    }
  }

  // File upload with multipart request
  static Future<Map<String, dynamic>> uploadFile(
    String endpoint,
    String filePath,
    String fieldName, {
    Map<String, String>? fields,
  }) async {
    try {
      if (kDebugMode) {
        print('🌐 UPLOAD Request: $baseUrl/$endpoint');
        print('📁 File Path: $filePath');
      }

      var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/$endpoint'));
      
      // Add file
      request.files.add(await http.MultipartFile.fromPath(fieldName, filePath));

      // Add additional fields
      if (fields != null) {
        request.fields.addAll(fields);
      }

      final response = await request.send().timeout(Duration(seconds: 60));
      final responseBody = await response.stream.bytesToString();
      
      return _handleResponse(http.Response(responseBody, response.statusCode));
    } on SocketException {
      return {
        'success': false,
        'error': 'No internet connection. Please check your network.',
      };
    } on http.ClientException {
      return {
        'success': false,
        'error': 'Server not reachable. Please try again later.',
      };
    } on FormatException {
      return {
        'success': false,
        'error': 'Invalid response format from server.',
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Unexpected error occurred: $e',
      };
    }
  }

  // Check server connectivity
  static Future<bool> checkServerConnectivity() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/chatbot/health/'),
      ).timeout(Duration(seconds: 10));

      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}