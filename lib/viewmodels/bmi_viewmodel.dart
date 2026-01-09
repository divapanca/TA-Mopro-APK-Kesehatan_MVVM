import 'package:flutter/material.dart';
import '../repositories/health_repository.dart';
import '../models/bmi_data.dart';

class BMIViewModel extends ChangeNotifier {
  final HealthRepository _repository = HealthRepository();
  
  BMIData _bmiData = BMIData(gender: 'Male');
  bool _isLoading = false;
  String? _error;
  
  BMIData get bmiData => _bmiData;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Load saved BMI data
  Future<void> loadSavedBMI() async {
    final savedData = await _repository.getBMI();
    if (savedData != null) {
      _bmiData = savedData;
      notifyListeners();
    }
  }
  
  void setGender(String gender) {
    _bmiData = BMIData(
      gender: gender,
      age: _bmiData.age,
      height: _bmiData.height,
      weight: _bmiData.weight,
      bmi: _bmiData.bmi,
      category: _bmiData.category,
    );
    notifyListeners();
  }
  
  void setAge(int age) {
    _bmiData = BMIData(
      gender: _bmiData.gender,
      age: age,
      height: _bmiData.height,
      weight: _bmiData.weight,
      bmi: _bmiData.bmi,
      category: _bmiData.category,
    );
    notifyListeners();
  }
  
  void setHeight(double height) {
    _bmiData = BMIData(
      gender: _bmiData.gender,
      age: _bmiData.age,
      height: height,
      weight: _bmiData.weight,
      bmi: _bmiData.bmi,
      category: _bmiData.category,
    );
    notifyListeners();
  }
  
  void setWeight(double weight) {
    _bmiData = BMIData(
      gender: _bmiData.gender,
      age: _bmiData.age,
      height: _bmiData.height,
      weight: weight,
      bmi: _bmiData.bmi,
      category: _bmiData.category,
    );
    notifyListeners();
  }
  
  Future<void> calculateBMI() async {
    if (_bmiData.height == null || _bmiData.weight == null) {
      _error = 'Please enter height and weight';
      notifyListeners();
      return;
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final bmi = _bmiData.weight! / ((_bmiData.height! / 100) * (_bmiData.height! / 100));
      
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
      
      _bmiData = BMIData(
        gender: _bmiData.gender,
        age: _bmiData.age,
        height: _bmiData.height,
        weight: _bmiData.weight,
        bmi: bmi,
        category: category,
        calculatedAt: DateTime.now(),
      );
      
      // Save to storage
      await _repository.saveBMI(_bmiData);
      
    } catch (e) {
      _error = 'Failed to calculate BMI: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void reset() {
    _bmiData = BMIData(gender: 'Male');
    _error = null;
    notifyListeners();
  }
}