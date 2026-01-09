import 'package:flutter/material.dart';
import '../repositories/health_repository.dart';
import '../models/ideal_weight_data.dart';

class IdealWeightViewModel extends ChangeNotifier {
  final HealthRepository _repository = HealthRepository();
  
  IdealWeightData _idealWeightData = IdealWeightData(gender: 'Male');
  bool _isLoading = false;
  String? _error;
  
  IdealWeightData get idealWeightData => _idealWeightData;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Load saved ideal weight data
  Future<void> loadSavedIdealWeight() async {
    final savedData = await _repository.getIdealWeight();
    if (savedData != null) {
      _idealWeightData = savedData;
      notifyListeners();
    }
  }
  
  void setGender(String gender) {
    _idealWeightData = IdealWeightData(
      gender: gender,
      age: _idealWeightData.age,
      height: _idealWeightData.height,
      idealWeightKg: _idealWeightData.idealWeightKg,
      idealWeightLbs: _idealWeightData.idealWeightLbs,
    );
    notifyListeners();
  }
  
  void setAge(int age) {
    _idealWeightData = IdealWeightData(
      gender: _idealWeightData.gender,
      age: age,
      height: _idealWeightData.height,
      idealWeightKg: _idealWeightData.idealWeightKg,
      idealWeightLbs: _idealWeightData.idealWeightLbs,
    );
    notifyListeners();
  }
  
  void setHeight(double height) {
    _idealWeightData = IdealWeightData(
      gender: _idealWeightData.gender,
      age: _idealWeightData.age,
      height: height,
      idealWeightKg: _idealWeightData.idealWeightKg,
      idealWeightLbs: _idealWeightData.idealWeightLbs,
    );
    notifyListeners();
  }
  
  Future<IdealWeightData?> calculateIdealWeight() async {
    if (_idealWeightData.height == null) {
      _error = 'Please enter height';
      notifyListeners();
      return null;
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      // Devine formula for ideal weight
      double idealWeight;
      final heightInch = _idealWeightData.height! / 2.54;
      
      if (_idealWeightData.gender.toLowerCase() == 'male') {
        idealWeight = 50 + 2.3 * (heightInch - 60);
      } else {
        idealWeight = 45.5 + 2.3 * (heightInch - 60);
      }
      
      // Adjust for age
      if (_idealWeightData.age != null && _idealWeightData.age! > 50) {
        idealWeight *= 0.95;
      }
      
      // Convert to pounds
      final pounds = idealWeight * 2.20462;
      
      // Create result data
      final result = IdealWeightData(
        gender: _idealWeightData.gender,
        age: _idealWeightData.age,
        height: _idealWeightData.height,
        idealWeightKg: idealWeight,
        idealWeightLbs: pounds,
        calculatedAt: DateTime.now(),
      );
      
      _idealWeightData = result;
      
      // Save to storage
      await _repository.saveIdealWeight(result);
      
      return result;
    } catch (e) {
      _error = 'Failed to calculate ideal weight: $e';
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void reset() {
    _idealWeightData = IdealWeightData(gender: 'Male');
    _error = null;
    notifyListeners();
  }
}