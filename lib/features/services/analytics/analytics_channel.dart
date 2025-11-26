import 'package:flutter/services.dart';

class AnalyticsChannel {
  static const MethodChannel _channel = MethodChannel('analytics_channel');

  static Future<void> logEvent(
    String eventName, {
    Map<String, dynamic>? parameters,
  }) async {
    await _channel.invokeMethod('logEvent', <String, dynamic>{
      'name': eventName,
      'params': parameters,
    });
  }
}
