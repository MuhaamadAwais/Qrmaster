import 'dart:convert';
import 'package:scannerapp/scanfeature/presentation/pages/modelscan.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScanStorage {

  static const String key = "scan_history";

  // 💾 SAVE
  static Future<void> saveScans(List<Modelscan> scans) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> data =
        scans.map((e) => jsonEncode(e.toJson())).toList();

    await prefs.setStringList(key, data);
  }

  // 📥 LOAD
  static Future<List<Modelscan>> loadScans() async {
    final prefs = await SharedPreferences.getInstance();

    List<String>? data = prefs.getStringList(key);

    if (data == null) return [];

    return data
        .map((e) => Modelscan.fromJson(jsonDecode(e)))
        .toList();
  }

  // 🗑 CLEAR
  static Future<void> clearScans() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}