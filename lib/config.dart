import 'package:flutter_dotenv/flutter_dotenv.dart';

class Config {
  static String get baseUrl =>
      (dotenv.env['API_BASE_URL'] ?? 'http://localhost:3000').replaceFirst(RegExp(r'\/$'), '');

  // ตัวช่วยต่อ path รูป
  static String getImageUrl(String path) {
    if (path.startsWith('http')) return path;
    if (path.startsWith('/')) {
      return '$baseUrl$path';
    }
    return '$baseUrl/$path';
  }
}

class AppConfig {
  static String get baseUrl => '${Config.baseUrl}/api';
}
