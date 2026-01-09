import 'package:http/http.dart' as http;
import 'dart:convert';

class HealthService {
  static const String _baseUrl = 'https://health-calculator-api.example.com';
  
  // BMI Calculation
  Future<Map<String, dynamic>> calculateBMI({
    required String gender,
    required int age,
    required double height,
    required double weight,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/bmi'),
        body: json.encode({
          'gender': gender,
          'age': age,
          'height': height,
          'weight': weight,
        }),
        headers: {'Content-Type': 'application/json'},
      );
      
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to calculate BMI');
      }
    } catch (e) {
      // Fallback to local calculation
      return _calculateBMILocal(height, weight);
    }
  }
  
  Map<String, dynamic> _calculateBMILocal(double height, double weight) {
    final bmi = weight / ((height / 100) * (height / 100));
    String category;
    
    if (bmi < 18.5) {
      category = 'Underweight';
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      category = 'Normal weight';
    } else if (bmi >= 25 && bmi <= 29.9) {
      category = 'Overweight';
    } else {
      category = 'Obesity';
    }
    
    return {
      'bmi': bmi.toStringAsFixed(1),
      'category': category,
    };
  }
  
  // Calories Calculation
  Future<Map<String, dynamic>> calculateCalories({
    required String gender,
    required int age,
    required double height,
    required double weight,
    required String activity,
  }) async {
    // Similar implementation for calories calculation
    return _calculateCaloriesLocal(gender, age, height, weight, activity);
  }
  
  Map<String, dynamic> _calculateCaloriesLocal(
    String gender, int age, double height, double weight, String activity
  ) {
    double bmr;
    
    if (gender.toLowerCase() == 'male') {
      bmr = 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
    } else {
      bmr = 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
    }
    
    double activityFactor;
    switch (activity.toLowerCase()) {
      case 'sedentary':
        activityFactor = 1.2;
        break;
      case 'light':
        activityFactor = 1.375;
        break;
      case 'moderate':
        activityFactor = 1.55;
        break;
      case 'active':
        activityFactor = 1.725;
        break;
      default:
        activityFactor = 1.2;
    }
    
    final calories = bmr * activityFactor;
    
    return {
      'calories': calories.toStringAsFixed(0),
      'bmr': bmr.toStringAsFixed(0),
    };
  }
  
  // Blood Volume Calculation
  Future<Map<String, dynamic>> calculateBloodVolume({
    required String gender,
    required double height,
    required double weight,
  }) async {
    // Nadler's formula
    double bloodVolume;
    
    if (gender.toLowerCase() == 'male') {
      bloodVolume = (0.3669 * (height / 100) * (height / 100) * (height / 100)) + 
                   (0.03219 * weight) + 0.6041;
    } else {
      bloodVolume = (0.3561 * (height / 100) * (height / 100) * (height / 100)) + 
                   (0.03308 * weight) + 0.1833;
    }
    
    return {
      'blood_volume': bloodVolume.toStringAsFixed(3),
      'unit': 'liters',
    };
  }
  
  // Ideal Weight Calculation
  Future<Map<String, dynamic>> calculateIdealWeight({
    required String gender,
    required int age,
    required double height,
  }) async {
    // Devine formula
    double idealWeight;
    
    if (gender.toLowerCase() == 'male') {
      idealWeight = 50 + 2.3 * ((height / 2.54) - 60);
    } else {
      idealWeight = 45.5 + 2.3 * ((height / 2.54) - 60);
    }
    
    // Adjust for age
    if (age > 50) {
      idealWeight *= 0.95;
    }
    
    final pounds = idealWeight * 2.20462;
    
    return {
      'ideal_weight_kg': idealWeight.toStringAsFixed(1),
      'ideal_weight_lbs': pounds.toStringAsFixed(1),
    };
  }
}