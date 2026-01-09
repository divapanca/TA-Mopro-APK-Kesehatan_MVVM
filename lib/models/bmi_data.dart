import 'package:flutter/foundation.dart';

class BMIData with ChangeNotifier {
  final String gender;
  final int? age;
  final double? height;
  final double? weight;
  final double? bmi;
  final String? category;
  final DateTime? calculatedAt;

  BMIData({
    required this.gender,
    this.age,
    this.height,
    this.weight,
    this.bmi,
    this.category,
    this.calculatedAt,
  });

  Map<String, dynamic> toJson() => {
    'gender': gender,
    'age': age,
    'height': height,
    'weight': weight,
    'bmi': bmi,
    'category': category,
    'calculatedAt': calculatedAt?.toIso8601String(),
  };

  factory BMIData.fromJson(Map<String, dynamic> json) {
    return BMIData(
      gender: json['gender'] ?? 'Male',
      age: json['age'],
      height: json['height']?.toDouble(),
      weight: json['weight']?.toDouble(),
      bmi: json['bmi']?.toDouble(),
      category: json['category'],
      calculatedAt: json['calculatedAt'] != null 
          ? DateTime.parse(json['calculatedAt']) 
          : null,
    );
  }
}