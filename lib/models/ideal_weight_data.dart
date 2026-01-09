import 'package:flutter/foundation.dart';

class IdealWeightData with ChangeNotifier {
  final String gender;
  final int? age;
  final double? height;
  final double? idealWeightKg;
  final double? idealWeightLbs;
  final DateTime? calculatedAt;

  IdealWeightData({
    required this.gender,
    this.age,
    this.height,
    this.idealWeightKg,
    this.idealWeightLbs,
    this.calculatedAt,
  });

  Map<String, dynamic> toJson() => {
    'gender': gender,
    'age': age,
    'height': height,
    'idealWeightKg': idealWeightKg,
    'idealWeightLbs': idealWeightLbs,
    'calculatedAt': calculatedAt?.toIso8601String(),
  };

  factory IdealWeightData.fromJson(Map<String, dynamic> json) {
    return IdealWeightData(
      gender: json['gender'] ?? 'Male',
      age: json['age'],
      height: json['height']?.toDouble(),
      idealWeightKg: json['idealWeightKg']?.toDouble(),
      idealWeightLbs: json['idealWeightLbs']?.toDouble(),
      calculatedAt: json['calculatedAt'] != null 
          ? DateTime.parse(json['calculatedAt']) 
          : null,
    );
  }
}