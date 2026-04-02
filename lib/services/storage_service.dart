import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String key = "saved_urls";

  static Future<List<Map<String, String>>> getUrls() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(key);

    if (data == null) return [];

    final List decoded = jsonDecode(data);
    return decoded.map((e) => Map<String, String>.from(e)).toList();
  }

  static Future<void> saveUrls(List<Map<String, String>> urls) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(urls));
  }

  static const String selectedKey = "selected_index";

  static Future<int> getSelectedIndex() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(selectedKey) ?? 0;
  }

  static Future<void> setSelectedIndex(int index) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(selectedKey, index);
  }
}
