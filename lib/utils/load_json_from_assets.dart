import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

Future<List<Map<String, dynamic>>> loadJsonFromAssets(String path) async {
  String jsonString = await rootBundle.loadString(path);
  final data = json.decode(jsonString) as List<dynamic>;
  return data.map((item) => item as Map<String, dynamic>).toList();
}
