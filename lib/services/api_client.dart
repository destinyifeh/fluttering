import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiClient {
  ApiClient();
  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<Map<String, String>> _getHeaders({
    Map<String, String>? extraHeaders,
  }) async {
    final token = await _getToken();

    final headers = {
      if (token != null) 'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
      'Accept': 'appliocatio/json',
      if (extraHeaders != null) ...extraHeaders,
    };
    return headers;
  }

  Future<http.Response> get(Uri url, {Map<String, String>? headers}) async {
    final mergeHeaders = await _getHeaders(extraHeaders: headers);
    debugPrint('➡️ GET REQUEST');
    debugPrint('URL: $url');
    debugPrint('Headers: $mergeHeaders');
    return http.get(url, headers: mergeHeaders);
  }

  Future<http.Response> post(
    Uri url, {
    Map<String, dynamic>? payload,
    Map<String, String>? headers,
  }) async {
    final mergeHeaders = await _getHeaders(extraHeaders: headers);

    debugPrint('➡️ POST REQUEST');
    debugPrint('URL: $url');
    debugPrint('Headers: $mergeHeaders');
    debugPrint('Payload: $payload');
    final body = payload != null ? jsonEncode(payload) : null;
    return http.post(url, headers: mergeHeaders, body: body);
  }
}
