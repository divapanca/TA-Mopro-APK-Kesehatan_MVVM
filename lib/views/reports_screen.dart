import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/home_viewmodel.dart';
import '../viewmodels/bmi_viewmodel.dart';
import '../viewmodels/calories_viewmodel.dart';
import '../viewmodels/blood_volume_viewmodel.dart';
import '../viewmodels/ideal_weight_viewmodel.dart';
import '../repositories/health_repository.dart';
import 'bmi_screen.dart';
import 'calories_screen.dart';
import 'blood_volume_screen.dart';
import 'ideal_weight_screen.dart';
import '../models/user_profile.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({Key? key}) : super(key: key);

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  late HealthRepository _healthRepository;
  Map<String, dynamic> _healthData = {};

  @override
  void initState() {
    super.initState();
    _healthRepository = HealthRepository();
    _loadHealthData();
  }

  Future<void> _loadHealthData() async {
    final data = await _healthRepository.getAllHealthData();
    setState(() {
      _healthData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Reports'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: _loadHealthData,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Health Summary',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              
              const SizedBox(height: 16),
              
              // User Profile Summary
              Consumer<HomeViewModel>(
                builder: (context, viewModel, child) {
                  return _buildProfileCard(viewModel.userProfile);
                },
              ),
              
              const SizedBox(height: 20),
              
              // BMI Report
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.monitor_weight, color: Colors.blue),
                          const SizedBox(width: 8),
                          const Text(
                            'BMI Report',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Tampilkan data BMI jika ada
                      if (_healthData['bmi'] != null)
                        _buildBMIData(_healthData['bmi']!),
                      if (_healthData['bmi'] == null)
                        const Text(
                          'Last calculated: Not yet calculated',
                          style: TextStyle(color: Colors.grey),
                        ),
                      
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChangeNotifierProvider(
                                create: (_) => BMIViewModel(),
                                child: const BMIScreen(),
                              ),
                            ),
                          );
                          // Reload data setelah kembali dari BMI screen
                          await _loadHealthData();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        child: const Text('Calculate BMI'),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Calories Report
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.local_fire_department, color: Colors.orange),
                          const SizedBox(width: 8),
                          const Text(
                            'Calories Report',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Tampilkan data Calories jika ada
                      if (_healthData['calories'] != null)
                        _buildCaloriesData(_healthData['calories']!),
                      if (_healthData['calories'] == null)
                        const Text(
                          'Daily calorie needs: Not yet calculated',
                          style: TextStyle(color: Colors.grey),
                        ),
                      
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChangeNotifierProvider(
                                create: (_) => CaloriesViewModel(),
                                child: const CaloriesScreen(),
                              ),
                            ),
                          );
                          await _loadHealthData();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        child: const Text('Calculate Calories'),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Blood Volume Report
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.water_drop, color: Colors.red),
                          const SizedBox(width: 8),
                          const Text(
                            'Blood Volume Report',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Tampilkan data Blood Volume jika ada
                      if (_healthData['bloodVolume'] != null)
                        _buildBloodVolumeData(_healthData['bloodVolume']!),
                      if (_healthData['bloodVolume'] == null)
                        const Text(
                          'Estimated blood volume: Not yet calculated',
                          style: TextStyle(color: Colors.grey),
                        ),
                      
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChangeNotifierProvider(
                                create: (_) => BloodVolumeViewModel(),
                                child: const BloodVolumeScreen(),
                              ),
                            ),
                          );
                          await _loadHealthData();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text('Calculate Blood Volume'),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Ideal Weight Report
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.person_outline, color: Colors.green),
                          const SizedBox(width: 8),
                          const Text(
                            'Ideal Weight Report',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Tampilkan data Ideal Weight jika ada
                      if (_healthData['idealWeight'] != null)
                        _buildIdealWeightData(_healthData['idealWeight']!),
                      if (_healthData['idealWeight'] == null)
                        const Text(
                          'Target weight range: Not yet calculated',
                          style: TextStyle(color: Colors.grey),
                        ),
                      
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ChangeNotifierProvider(
                                create: (_) => IdealWeightViewModel(),
                                child: const IdealWeightScreen(),
                              ),
                            ),
                          );
                          await _loadHealthData();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: const Text('Calculate Ideal Weight'),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Tips Section
              Card(
                color: Colors.green[50],
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.lightbulb_outline, color: Colors.green),
                          const SizedBox(width: 8),
                          const Text(
                            'Health Tips',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildTipItem(
                        'Check your BMI regularly to monitor your weight status',
                      ),
                      _buildTipItem(
                        'Track your daily calorie intake for weight management',
                      ),
                      _buildTipItem(
                        'Know your ideal weight range for better health planning',
                      ),
                      _buildTipItem(
                        'Stay hydrated and maintain healthy blood volume',
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk menampilkan data BMI
  Widget _buildBMIData(dynamic bmiData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'BMI Score: ${bmiData.bmi?.toStringAsFixed(1) ?? "N/A"}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Category: ${bmiData.category ?? "N/A"}',
          style: TextStyle(
            fontSize: 14,
            color: _getBMIColor(bmiData.category),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Last calculated: ${_formatDate(bmiData.calculatedAt)}',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Widget untuk menampilkan data Calories
  Widget _buildCaloriesData(dynamic caloriesData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Daily Calories: ${caloriesData.calories?.toStringAsFixed(0) ?? "N/A"} kcal',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Activity Level: ${caloriesData.activity ?? "N/A"}',
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          'BMR: ${caloriesData.bmr?.toStringAsFixed(0) ?? "N/A"} kcal',
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          'Last calculated: ${_formatDate(caloriesData.calculatedAt)}',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Widget untuk menampilkan data Blood Volume
  Widget _buildBloodVolumeData(dynamic bloodVolumeData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Blood Volume: ${bloodVolumeData.bloodVolume?.toStringAsFixed(2) ?? "N/A"} liters',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Last calculated: ${_formatDate(bloodVolumeData.calculatedAt)}',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Widget untuk menampilkan data Ideal Weight
  Widget _buildIdealWeightData(dynamic idealWeightData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ideal Weight: ${idealWeightData.idealWeightKg?.toStringAsFixed(1) ?? "N/A"} kg',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '(${idealWeightData.idealWeightLbs?.toStringAsFixed(1) ?? "N/A"} lbs)',
          style: const TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          'Last calculated: ${_formatDate(idealWeightData.calculatedAt)}',
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Helper untuk format tanggal
  String _formatDate(DateTime? date) {
    if (date == null) return 'N/A';
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  // Helper untuk warna BMI
  Color _getBMIColor(String? category) {
    switch (category?.toLowerCase()) {
      case 'underweight':
        return Colors.orange;
      case 'normal weight':
        return Colors.green;
      case 'overweight':
        return Colors.orange;
      case 'obesity':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildProfileCard(UserProfile? profile) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile?.name ?? 'No Name Set',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Gender: ${profile?.gender ?? 'Not set'}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  if (profile?.age != null)
                    Text(
                      'Age: ${profile!.age} years',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  if (profile?.height != null)
                    Text(
                      'Height: ${profile!.height} cm',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  if (profile?.weight != null)
                    Text(
                      'Weight: ${profile!.weight} kg',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.circle, size: 8, color: Colors.green),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: Colors.grey[700]),
            ),
          ),
        ],
      )
    );
  }
}