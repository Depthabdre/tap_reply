import 'package:flutter/services.dart';
import '../../../../core/error/exceptions.dart';

abstract class AccessibilityService {
  Future<String> getScreenText();
}

class AccessibilityServiceImpl implements AccessibilityService {
  static const MethodChannel _channel = MethodChannel('com.tapreply/accessibility');

  @override
  Future<String> getScreenText() async {
    try {
      final String? screenText = await _channel.invokeMethod('getScreenText');
      if (screenText == null || screenText.isEmpty) {
        throw CacheException(message: 'No text found on screen.');
      }
      return screenText;
    } on PlatformException catch (e) {
      throw CacheException(message: 'Failed to get screen text: ${e.message}');
    } catch (e) {
      throw UnknownException(message: 'Unknown error reading screen: $e');
    }
  }
}
