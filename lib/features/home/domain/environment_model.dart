import 'package:flutter/material.dart';

class EnvironmentModel {
  final int aqi;
  final String aqiCategory;
  final double temperature;
  final int humidity;
  final double heatIndex;
  final DateTime timestamp;

  EnvironmentModel({
    required this.aqi,
    required this.aqiCategory,
    required this.temperature,
    required this.humidity,
    required this.heatIndex,
    required this.timestamp,
  });

  Color get aqiColor {
    if (aqi <= 50) return Colors.green;
    if (aqi <= 100) return Colors.yellow;
    if (aqi <= 150) return Colors.orange;
    if (aqi <= 200) return Colors.red;
    if (aqi <= 300) return Colors.purple;
    return Colors.brown;
  }

  String get aqiEmoji {
    if (aqi <= 50) return '😊';
    if (aqi <= 100) return '😐';
    if (aqi <= 150) return '😷';
    if (aqi <= 200) return '🤢';
    if (aqi <= 300) return '🤮';
    return '💀';
  }
}
