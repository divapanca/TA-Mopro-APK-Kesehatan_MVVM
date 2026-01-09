import 'package:flutter/material.dart';
import '../repositories/user_repository.dart';
import '../models/user_profile.dart';

class HomeViewModel extends ChangeNotifier {
  final UserRepository _userRepository = UserRepository();
  UserProfile? _userProfile;

  HomeViewModel() {
    _loadProfile();
  }

  UserProfile? get userProfile => _userProfile;
  String? get userName => _userProfile?.name;
  String? get userGender => _userProfile?.gender;

  Future<void> _loadProfile() async {
    _userProfile = await _userRepository.getProfile();
    notifyListeners();
  }

  void updateProfile(UserProfile profile) {
    _userProfile = profile;
    _userRepository.saveProfile(profile);
    notifyListeners();
  }
}