import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvConfig {
  static Future<void> init() async {
    await dotenv.load(fileName: ".env");
  }

  static String get geminiApiKey => _get('GEMINI_API_KEY');

  static String _get(String name) {
    final value = dotenv.env[name];
    if (value == null) {
      throw Exception('Environment variable $name not found in .env file.');
    }
    return value;
  }
}
