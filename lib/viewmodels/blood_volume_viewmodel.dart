import 'package:flutter/material.dart';
import '../repositories/health_repository.dart';
import '../models/blood_volume_data.dart';

class BloodVolumeViewModel extends ChangeNotifier {
  final HealthRepository _repository = HealthRepository();
  
  BloodVolumeData _bloodVolumeData = BloodVolumeData(gender: 'Male');
  bool _isLoading = false;
  String? _error;
  
  BloodVolumeData get bloodVolumeData => _bloodVolumeData;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Load saved blood volume data
  Future<void> loadSavedBloodVolume() async {
    final savedData = await _repository.getBloodVolume();
    if (savedData != null) {
      _bloodVolumeData = savedData;
      notifyListeners();
    }
  }
  
  void setGender(String gender) {
    _bloodVolumeData = BloodVolumeData(
      gender: gender,
      height: _bloodVolumeData.height,
      weight: _bloodVolumeData.weight,
      bloodVolume: _bloodVolumeData.bloodVolume,
    );
    notifyListeners();
  }
  
  void setHeight(double height) {
    _bloodVolumeData = BloodVolumeData(
      gender: _bloodVolumeData.gender,
      height: height,
      weight: _bloodVolumeData.weight,
      bloodVolume: _bloodVolumeData.bloodVolume,
    );
    notifyListeners();
  }
  
  void setWeight(double weight) {
    _bloodVolumeData = BloodVolumeData(
      gender: _bloodVolumeData.gender,
      height: _bloodVolumeData.height,
      weight: weight,
      bloodVolume: _bloodVolumeData.bloodVolume,
    );
    notifyListeners();
  }
  
  Future<BloodVolumeData?> calculateBloodVolume() async {
    if (_bloodVolumeData.height == null || _bloodVolumeData.weight == null) {
      _error = 'Please enter height and weight';
      notifyListeners();
      return null;
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      // Nadler's formula for blood volume calculation
      double bloodVolume;
      final heightM = _bloodVolumeData.height! / 100;
      
      if (_bloodVolumeData.gender.toLowerCase() == 'male') {
        bloodVolume = (0.3669 * heightM * heightM * heightM) + 
                     (0.03219 * _bloodVolumeData.weight!) + 0.6041;
      } else {
        bloodVolume = (0.3561 * heightM * heightM * heightM) + 
                     (0.03308 * _bloodVolumeData.weight!) + 0.1833;
      }
      
      // Convert to liters
      bloodVolume = bloodVolume;
      
      // Create result data
      final result = BloodVolumeData(
        gender: _bloodVolumeData.gender,
        height: _bloodVolumeData.height,
        weight: _bloodVolumeData.weight,
        bloodVolume: bloodVolume,
        calculatedAt: DateTime.now(),
      );
      
      _bloodVolumeData = result;
      
      // Save to storage
      await _repository.saveBloodVolume(result);
      
      return result;
    } catch (e) {
      _error = 'Failed to calculate blood volume: $e';
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void reset() {
    _bloodVolumeData = BloodVolumeData(gender: 'Male');
    _error = null;
    notifyListeners();
  }
}