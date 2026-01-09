import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/profile_viewmodel.dart';
import '../viewmodels/home_viewmodel.dart';
import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _heightController;
  late TextEditingController _weightController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _ageController = TextEditingController();
    _heightController = TextEditingController();
    _weightController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateControllers();
  }

  void _updateControllers() {
    final viewModel = Provider.of<ProfileViewModel>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_nameController.text != viewModel.name) {
        _nameController.text = viewModel.name;
      }
      if (_ageController.text != (viewModel.age?.toString() ?? '')) {
        _ageController.text = viewModel.age?.toString() ?? '';
      }
      if (_heightController.text != (viewModel.height?.toString() ?? '')) {
        _heightController.text = viewModel.height?.toString() ?? '';
      }
      if (_weightController.text != (viewModel.weight?.toString() ?? '')) {
        _weightController.text = viewModel.weight?.toString() ?? '';
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Warna utama abu-abu
    const primaryGrayColor = Color(0xFF616161); // Abu-abu gelap
    const lightGrayColor = Color(0xFFF5F5F5); // Abu-abu terang untuk background
    const mediumGrayColor = Color(0xFF9E9E9E); // Abu-abu medium
    const darkGrayColor = Color(0xFF424242); // Abu-abu sangat gelap

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: primaryGrayColor, // Abu-abu gelap
        foregroundColor: Colors.white,
        elevation: 1,
      ),
      backgroundColor: lightGrayColor, // Background abu-abu terang
      body: Consumer<ProfileViewModel>(
        builder: (context, viewModel, child) {
          // Update controllers
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_nameController.text != viewModel.name) {
              _nameController.text = viewModel.name;
            }
            if (_ageController.text != (viewModel.age?.toString() ?? '')) {
              _ageController.text = viewModel.age?.toString() ?? '';
            }
            if (_heightController.text != (viewModel.height?.toString() ?? '')) {
              _heightController.text = viewModel.height?.toString() ?? '';
            }
            if (_weightController.text != (viewModel.weight?.toString() ?? '')) {
              _weightController.text = viewModel.weight?.toString() ?? '';
            }
          });

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: primaryGrayColor, // Abu-abu gelap
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Name Information',
                        style: TextStyle(
                          fontSize: 14,
                          color: mediumGrayColor, // Abu-abu medium
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Name Input
                _buildSectionTitle('Name', darkGrayColor),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter Name',
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                    style: const TextStyle(fontSize: 16, color: darkGrayColor),
                    onChanged: viewModel.setName,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Gender Selection
                _buildSectionTitle('Gender', darkGrayColor),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _buildGenderButton(
                        label: 'Male',
                        isSelected: viewModel.gender == 'Male',
                        onTap: () => viewModel.setGender('Male'),
                        primaryGrayColor: primaryGrayColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildGenderButton(
                        label: 'Female',
                        isSelected: viewModel.gender == 'Female',
                        onTap: () => viewModel.setGender('Female'),
                        primaryGrayColor: primaryGrayColor,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Age Input (Optional)
                _buildSectionTitle('Age (Optional)', darkGrayColor),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter Age',
                      hintStyle: TextStyle(color: Colors.grey),
                      suffixText: 'years old',
                      suffixStyle: TextStyle(color: mediumGrayColor),
                    ),
                    style: const TextStyle(fontSize: 16, color: darkGrayColor),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        viewModel.setAge('');
                      } else {
                        viewModel.setAge(value);
                      }
                    },
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Height Input (Optional)
                _buildSectionTitle('Height (Optional)', darkGrayColor),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _heightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter Height',
                      hintStyle: TextStyle(color: Colors.grey),
                      suffixText: 'cm',
                      suffixStyle: TextStyle(color: mediumGrayColor),
                    ),
                    style: const TextStyle(fontSize: 16, color: darkGrayColor),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        viewModel.setHeight('');
                      } else {
                        viewModel.setHeight(value);
                      }
                    },
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Weight Input (Optional)
                _buildSectionTitle('Weight (Optional)', darkGrayColor),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _weightController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Enter Weight',
                      hintStyle: TextStyle(color: Colors.grey),
                      suffixText: 'kg',
                      suffixStyle: TextStyle(color: mediumGrayColor),
                    ),
                    style: const TextStyle(fontSize: 16, color: darkGrayColor),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        viewModel.setWeight('');
                      } else {
                        viewModel.setWeight(value);
                      }
                    },
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Error Message
                if (viewModel.error != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error, color: primaryGrayColor, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            viewModel.error!,
                            style: TextStyle(color: darkGrayColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                
                // Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final success = await viewModel.saveProfile();
                      if (success) {
                        // Update home viewmodel
                        final homeViewModel = Provider.of<HomeViewModel>(
                          context,
                          listen: false,
                        );
                        homeViewModel.updateProfile(
                          UserProfile(
                            name: viewModel.name,
                            gender: viewModel.gender,
                            age: viewModel.age,
                            height: viewModel.height,
                            weight: viewModel.weight,
                          ),
                        );
                        
                        // Check if widget is still mounted
                        if (mounted) {
                          Navigator.pop(context);
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGrayColor, // Abu-abu gelap
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 2,
                      shadowColor: Colors.grey.withOpacity(0.3),
                    ),
                    child: viewModel.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Finish',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildSectionTitle(String title, Color color) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color,
      ),
    );
  }
  
  Widget _buildGenderButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    required Color primaryGrayColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? primaryGrayColor : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? primaryGrayColor : Colors.grey[300]!,
            width: 1.5,
          ),
          boxShadow: isSelected 
              ? [
                  BoxShadow(
                    color: primaryGrayColor.withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}