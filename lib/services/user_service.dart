import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:learner/contants.dart';
import 'package:learner/services/api_client.dart';

class UserService {
  final api = ApiClient();
  //String getUserUrl2 = dotenv.get('GET_USER_API_URL');
  //final getUserUrl = dotenv.env['GET_USER_API_URL'];

  final getUserUrl = AppConfig.userApiBaseUrl;
  final getUserPhotoUrl = AppConfig.userPhotoApiBaseUrl;

  Future<List<Map<String, dynamic>>> getUsers() async {
    // print('varrr $getUserUrl');
    // print('varrr22 $getUserUrl2');
    try {
      final url = Uri.parse(getUserUrl);

      // final response = await http.get(url);

      final response = await api.get(url);
      //final List decodedData2 = jsonDecode(response.body);

      //debugPrint('Decode res2 ${response.body}');
      //debugPrint('Decode res3 ${response.body}');
      if (response.statusCode != 200) {
        throw Exception('Failed to fetch users: ${response.statusCode}');
        // return [];
      }
      final Map<String, dynamic> decodedData = jsonDecode(response.body);

      final List responseData = decodedData['results'];
      //final List decodedData = jsonDecode(response.body);

      //debugPrint('Decode res $decodedData');

      final data = responseData.cast<Map<String, dynamic>>();
      debugPrint('Decodedd  $data');

      //  final data = response.body;

      return data;
    } catch (err) {
      debugPrint('Fetching err: $err');
      rethrow;
      //return [];
    }
  }

  Future<List<Map<String, dynamic>>> getUsersPhoto() async {
    // print('varrr $getUserUrl');
    // print('varrr22 $getUserUrl2');
    try {
      final url = Uri.parse(getUserPhotoUrl);

      // final response = await http.get(url);

      final response = await api.get(url);

      if (response.statusCode != 200) {
        throw Exception('Failed to fetch users: ${response.statusCode}');
        // return [];
      }

      final List decodedData = jsonDecode(response.body);

      debugPrint('Decode photos $decodedData');

      final data = decodedData.cast<Map<String, dynamic>>();
      debugPrint('Decodedd photo  $data');

      return data;
    } catch (err) {
      debugPrint('Fetching err: $err');
      rethrow;
      //return [];
    }
  }
}
