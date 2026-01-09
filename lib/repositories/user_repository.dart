import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

class UserRepository {
  static const String _profileKey = 'user_profile';
  
  Future<UserProfile?> getProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_profileKey);
      
      if (jsonString != null) {
        final json = jsonDecode(jsonString);
        return UserProfile(
          name: json['name'] ?? '',
          gender: json['gender'] ?? 'Male',
          age: json['age'],
          height: json['height'] != null ? json['height'].toDouble() : null,
          weight: json['weight'] != null ? json['weight'].toDouble() : null,
        );
      }
    } catch (e) {
      print('Error loading profile: $e');
    }
    
    return null;
  }
  
  Future<void> saveProfile(UserProfile profile) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = jsonEncode(profile.toJson());
      await prefs.setString(_profileKey, jsonString);
    } catch (e) {
      print('Error saving profile: $e');
      rethrow;
    }
  }
}