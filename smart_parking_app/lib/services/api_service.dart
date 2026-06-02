import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String KEY_BASE_URL = 'base_url';
  static const String KEY_TOKEN = 'auth_token';

  Future<String?> getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(KEY_BASE_URL) ?? 'https://stoic-pastrami-debit.ngrok-free.dev';
  }

  Future<void> setBaseUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }
    await prefs.setString(KEY_BASE_URL, url);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(KEY_TOKEN);
  }

  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(KEY_TOKEN, token);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(KEY_TOKEN);
  }

  Future<Map<String, String>> _getHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'ngrok-skip-browser-warning': '69420',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    final baseUrl = await getBaseUrl();
    if (baseUrl == null) throw Exception("Vui lòng cài đặt Base URL (Ngrok) trước!");

    final response = await http.post(
      Uri.parse('$baseUrl/api/login'),
      headers: {
        'Content-Type': 'application/json',
        'ngrok-skip-browser-warning': '69420'
      },
      body: jsonEncode({'username': username, 'password': password}),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200 && data['status'] == 'success') {
      await setToken(data['token']);
      return data;
    } else {
      throw Exception(data['message'] ?? 'Đăng nhập thất bại');
    }
  }

  Future<Map<String, dynamic>> getSpots() async {
    final baseUrl = await getBaseUrl();
    if (baseUrl == null) throw Exception("Chưa cài đặt URL");

    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$baseUrl/api/spots'), headers: headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Lỗi khi lấy dữ liệu bãi đỗ: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> reserveSpot(Map<String, dynamic> payload) async {
    final baseUrl = await getBaseUrl();
    if (baseUrl == null) throw Exception("Chưa cài đặt URL");

    final headers = await _getHeaders();
    final response = await http.post(
      Uri.parse('$baseUrl/api/reserve'),
      headers: headers,
      body: jsonEncode(payload),
    );

    final data = jsonDecode(response.body);
    if (response.statusCode == 200 && data['status'] == 'success') {
      return data;
    } else {
      throw Exception(data['message'] ?? 'Lỗi khi đặt chỗ');
    }
  }

  Future<Map<String, dynamic>> getHistory() async {
    final baseUrl = await getBaseUrl();
    if (baseUrl == null) throw Exception("Chưa cài đặt URL");

    final headers = await _getHeaders();
    final response = await http.get(Uri.parse('$baseUrl/api/history'), headers: headers);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Lỗi khi lấy lịch sử: ${response.statusCode}');
    }
  }
}
