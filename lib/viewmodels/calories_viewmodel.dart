import 'package:flutter/material.dart';
import '../repositories/health_repository.dart';
import '../models/calories_data.dart';

class CaloriesViewModel extends ChangeNotifier {
  final HealthRepository _repository = HealthRepository();
  
  CaloriesData _caloriesData = CaloriesData(
    gender: 'Male',
    activity: 'Normal',
  );
  bool _isLoading = false;
  String? _error;
  
  CaloriesData get caloriesData => _caloriesData;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Load saved calories data
  Future<void> loadSavedCalories() async {
    final savedData = await _repository.getCalories();
    if (savedData != null) {
      _caloriesData = savedData;
      notifyListeners();
    }
  }
  
  void setGender(String gender) {
    _caloriesData = CaloriesData(
      gender: gender,
      age: _caloriesData.age,
      height: _caloriesData.height,
      weight: _caloriesData.weight,
      activity: _caloriesData.activity,
      calories: _caloriesData.calories,
      bmr: _caloriesData.bmr,
    );
    notifyListeners();
  }
  
  void setAge(int age) {
    _caloriesData = CaloriesData(
      gender: _caloriesData.gender,
      age: age,
      height: _caloriesData.height,
      weight: _caloriesData.weight,
      activity: _caloriesData.activity,
      calories: _caloriesData.calories,
      bmr: _caloriesData.bmr,
    );
    notifyListeners();
  }
  
  void setHeight(double height) {
    _caloriesData = CaloriesData(
      gender: _caloriesData.gender,
      age: _caloriesData.age,
      height: height,
      weight: _caloriesData.weight,
      activity: _caloriesData.activity,
      calories: _caloriesData.calories,
      bmr: _caloriesData.bmr,
    );
    notifyListeners();
  }
  
  void setWeight(double weight) {
    _caloriesData = CaloriesData(
      gender: _caloriesData.gender,
      age: _caloriesData.age,
      height: _caloriesData.height,
      weight: weight,
      activity: _caloriesData.activity,
      calories: _caloriesData.calories,
      bmr: _caloriesData.bmr,
    );
    notifyListeners();
  }
  
  void setActivity(String activity) {
    _caloriesData = CaloriesData(
      gender: _caloriesData.gender,
      age: _caloriesData.age,
      height: _caloriesData.height,
      weight: _caloriesData.weight,
      activity: activity,
      calories: _caloriesData.calories,
      bmr: _caloriesData.bmr,
    );
    notifyListeners();
  }
  
  Future<CaloriesData?> calculateCalories() async {
    if (_caloriesData.height == null || 
        _caloriesData.weight == null || 
        _caloriesData.age == null) {
      _error = 'Please enter all required fields';
      notifyListeners();
      return null;
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      // Calculate BMR (Basal Metabolic Rate)
      double bmr;
      if (_caloriesData.gender.toLowerCase() == 'male') {
        bmr = 88.362 + (13.397 * _caloriesData.weight!) + 
              (4.799 * _caloriesData.height!) - (5.677 * _caloriesData.age!);
      } else {
        bmr = 447.593 + (9.247 * _caloriesData.weight!) + 
              (3.098 * _caloriesData.height!) - (4.330 * _caloriesData.age!);
      }
      
      // Calculate TDEE (Total Daily Energy Expenditure) based on activity level
      double activityFactor;
      switch (_caloriesData.activity.toLowerCase()) {
        case 'sedentary':
          activityFactor = 1.2;
          break;
        case 'light':
          activityFactor = 1.375;
          break;
        case 'normal':
          activityFactor = 1.55;
          break;
        case 'active':
          activityFactor = 1.725;
          break;
        case 'very active':
          activityFactor = 1.9;
          break;
        default:
          activityFactor = 1.55;
      }
      
      final calories = bmr * activityFactor;
      
      // Create result data
      final result = CaloriesData(
        gender: _caloriesData.gender,
        age: _caloriesData.age,
        height: _caloriesData.height,
        weight: _caloriesData.weight,
        activity: _caloriesData.activity,
        calories: calories,
        bmr: bmr,
        calculatedAt: DateTime.now(),
      );
      
      _caloriesData = result;
      
      // Save to storage
      await _repository.saveCalories(result);
      
      return result;
    } catch (e) {
      _error = 'Failed to calculate calories: $e';
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void reset() {
    _caloriesData = CaloriesData(gender: 'Male', activity: 'Normal');
    _error = null;
    notifyListeners();
  }
}