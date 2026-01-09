import 'package:flutter/material.dart';
import '../repositories/user_repository.dart';
import '../models/user_profile.dart';

class ProfileViewModel extends ChangeNotifier {
  final UserRepository _userRepository = UserRepository();
  
  String _name = '';
  String _gender = 'Male';
  int? _age;
  double? _height;
  double? _weight;
  bool _isLoading = false;
  String? _error;
  
  String get name => _name;
  String get gender => _gender;
  int? get age => _age;
  double? get height => _height;
  double? get weight => _weight;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // TAMBAHKAN GETTER INI:
  UserProfile get userProfile => UserProfile(
    name: _name,
    gender: _gender,
    age: _age,
    height: _height,
    weight: _weight,
  );
  
  ProfileViewModel() {
    _loadProfile();
  }
  
  Future<void> _loadProfile() async {
    final profile = await _userRepository.getProfile();
    if (profile != null) {
      _name = profile.name;
      _gender = profile.gender;
      _age = profile.age;
      _height = profile.height;
      _weight = profile.weight;
      notifyListeners();
    }
  }
  
  void setName(String value) {
    _name = value;
    _error = null;
    notifyListeners();
  }
  
  void setGender(String value) {
    _gender = value;
    notifyListeners();
  }
  
  void setAge(String value) {
    _age = int.tryParse(value);
    _error = null;
    notifyListeners();
  }
  
  void setHeight(String value) {
    _height = double.tryParse(value);
    _error = null;
    notifyListeners();
  }
  
  void setWeight(String value) {
    _weight = double.tryParse(value);
    _error = null;
    notifyListeners();
  }
  
  Future<bool> saveProfile() async {
    if (_name.isEmpty) {
      _error = 'Please enter your name';
      notifyListeners();
      return false;
    }
    
    _isLoading = true;
    notifyListeners();
    
    try {
      final profile = UserProfile(
        name: _name,
        gender: _gender,
        age: _age,
        height: _height,
        weight: _weight,
      );
      
      await _userRepository.saveProfile(profile);
      return true;
    } catch (e) {
      _error = 'Failed to save profile: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}