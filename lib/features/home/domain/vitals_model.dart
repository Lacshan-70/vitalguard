class VitalsModel {
  final int heartRate;
  final int spO2;
  final double bodyTemp;
  final DateTime timestamp;

  VitalsModel({
    required this.heartRate,
    required this.spO2,
    required this.bodyTemp,
    required this.timestamp,
  });

  bool get isHeartRateNormal => heartRate >= 60 && heartRate <= 100;
  bool get isSpO2Normal => spO2 >= 95;
  bool get isTempNormal => bodyTemp >= 36.1 && bodyTemp <= 37.2;

  VitalsModel copyWith({
    int? heartRate,
    int? spO2,
    double? bodyTemp,
    DateTime? timestamp,
  }) {
    return VitalsModel(
      heartRate: heartRate ?? this.heartRate,
      spO2: spO2 ?? this.spO2,
      bodyTemp: bodyTemp ?? this.bodyTemp,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
