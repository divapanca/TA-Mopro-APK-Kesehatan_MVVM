import 'package:flutter/foundation.dart';

class BloodVolumeData with ChangeNotifier {
  final String gender;
  final double? height;
  final double? weight;
  final double? bloodVolume;
  final DateTime? calculatedAt;

  BloodVolumeData({
    required this.gender,
    this.height,
    this.weight,
    this.bloodVolume,
    this.calculatedAt,
  });

  Map<String, dynamic> toJson() => {
    'gender': gender,
    'height': height,
    'weight': weight,
    'bloodVolume': bloodVolume,
    'calculatedAt': calculatedAt?.toIso8601String(),
  };

  factory BloodVolumeData.fromJson(Map<String, dynamic> json) {
    return BloodVolumeData(
      gender: json['gender'] ?? 'Male',
      height: json['height']?.toDouble(),
      weight: json['weight']?.toDouble(),
      bloodVolume: json['bloodVolume']?.toDouble(),
      calculatedAt: json['calculatedAt'] != null 
          ? DateTime.parse(json['calculatedAt']) 
          : null,
    );
  }
}