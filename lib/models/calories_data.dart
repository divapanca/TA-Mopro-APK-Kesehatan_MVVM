import 'package:flutter/foundation.dart';

class CaloriesData with ChangeNotifier {
  final String gender;
  final int? age;
  final double? height;
  final double? weight;
  final String activity;
  final double? calories;
  final double? bmr;
  final DateTime? calculatedAt;

  CaloriesData({
    required this.gender,
    this.age,
    this.height,
    this.weight,
    required this.activity,
    this.calories,
    this.bmr,
    this.calculatedAt,
  });

  Map<String, dynamic> toJson() => {
    'gender': gender,
    'age': age,
    'height': height,
    'weight': weight,
    'activity': activity,
    'calories': calories,
    'bmr': bmr,
    'calculatedAt': calculatedAt?.toIso8601String(),
  };

  factory CaloriesData.fromJson(Map<String, dynamic> json) {
    return CaloriesData(
      gender: json['gender'] ?? 'Male',
      age: json['age'],
      height: json['height']?.toDouble(),
      weight: json['weight']?.toDouble(),
      activity: json['activity'] ?? 'Normal',
      calories: json['calories']?.toDouble(),
      bmr: json['bmr']?.toDouble(),
      calculatedAt: json['calculatedAt'] != null 
          ? DateTime.parse(json['calculatedAt']) 
          : null,
    );
  }
}