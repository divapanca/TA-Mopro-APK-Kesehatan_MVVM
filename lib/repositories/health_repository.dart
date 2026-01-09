import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/bmi_data.dart';
import '../models/calories_data.dart';
import '../models/blood_volume_data.dart';
import '../models/ideal_weight_data.dart';

class HealthRepository {
  static const String _bmiKey = 'bmi_data';
  static const String _caloriesKey = 'calories_data';
  static const String _bloodVolumeKey = 'blood_volume_data';
  static const String _idealWeightKey = 'ideal_weight_data';

  // Save BMI Data
  Future<void> saveBMI(BMIData data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bmiData = BMIData(
        gender: data.gender,
        age: data.age,
        height: data.height,
        weight: data.weight,
        bmi: data.bmi,
        category: data.category,
        calculatedAt: DateTime.now(),
      );
      
      await prefs.setString(_bmiKey, jsonEncode(bmiData.toJson()));
    } catch (e) {
      print('Error saving BMI: $e');
      rethrow;
    }
  }

  // Get BMI Data
  Future<BMIData?> getBMI() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_bmiKey);
      
      if (jsonString != null) {
        final json = jsonDecode(jsonString);
        return BMIData.fromJson(json);
      }
    } catch (e) {
      print('Error loading BMI: $e');
    }
    return null;
  }

  // Save Calories Data
  Future<void> saveCalories(CaloriesData data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final caloriesData = CaloriesData(
        gender: data.gender,
        age: data.age,
        height: data.height,
        weight: data.weight,
        activity: data.activity,
        calories: data.calories,
        bmr: data.bmr,
        calculatedAt: DateTime.now(),
      );
      
      await prefs.setString(_caloriesKey, jsonEncode(caloriesData.toJson()));
    } catch (e) {
      print('Error saving Calories: $e');
      rethrow;
    }
  }

  // Get Calories Data
  Future<CaloriesData?> getCalories() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_caloriesKey);
      
      if (jsonString != null) {
        final json = jsonDecode(jsonString);
        return CaloriesData.fromJson(json);
      }
    } catch (e) {
      print('Error loading Calories: $e');
    }
    return null;
  }

  // Save Blood Volume Data
  Future<void> saveBloodVolume(BloodVolumeData data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bloodVolumeData = BloodVolumeData(
        gender: data.gender,
        height: data.height,
        weight: data.weight,
        bloodVolume: data.bloodVolume,
        calculatedAt: DateTime.now(),
      );
      
      await prefs.setString(_bloodVolumeKey, jsonEncode(bloodVolumeData.toJson()));
    } catch (e) {
      print('Error saving Blood Volume: $e');
      rethrow;
    }
  }

  // Get Blood Volume Data
  Future<BloodVolumeData?> getBloodVolume() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_bloodVolumeKey);
      
      if (jsonString != null) {
        final json = jsonDecode(jsonString);
        return BloodVolumeData.fromJson(json);
      }
    } catch (e) {
      print('Error loading Blood Volume: $e');
    }
    return null;
  }

  // Save Ideal Weight Data
  Future<void> saveIdealWeight(IdealWeightData data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final idealWeightData = IdealWeightData(
        gender: data.gender,
        age: data.age,
        height: data.height,
        idealWeightKg: data.idealWeightKg,
        idealWeightLbs: data.idealWeightLbs,
        calculatedAt: DateTime.now(),
      );
      
      await prefs.setString(_idealWeightKey, jsonEncode(idealWeightData.toJson()));
    } catch (e) {
      print('Error saving Ideal Weight: $e');
      rethrow;
    }
  }

  // Get Ideal Weight Data
  Future<IdealWeightData?> getIdealWeight() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_idealWeightKey);
      
      if (jsonString != null) {
        final json = jsonDecode(jsonString);
        return IdealWeightData.fromJson(json);
      }
    } catch (e) {
      print('Error loading Ideal Weight: $e');
    }
    return null;
  }

  // Get All Health Data
  Future<Map<String, dynamic>> getAllHealthData() async {
    final bmiData = await getBMI();
    final caloriesData = await getCalories();
    final bloodVolumeData = await getBloodVolume();
    final idealWeightData = await getIdealWeight();

    return {
      'bmi': bmiData,
      'calories': caloriesData,
      'bloodVolume': bloodVolumeData,
      'idealWeight': idealWeightData,
    };
  }
}