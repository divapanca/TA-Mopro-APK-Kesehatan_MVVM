import 'package:flutter/material.dart';
import '../models/blood_volume_data.dart';

class BloodVolumeResultScreen extends StatelessWidget {
  final BloodVolumeData bloodVolumeData;
  
  const BloodVolumeResultScreen({
    Key? key,
    required this.bloodVolumeData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bloodVolume = bloodVolumeData.bloodVolume ?? 0;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blood Volume'),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Result Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    'Your total blood volume is',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600], // ✅ TANPA const
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        bloodVolume.toStringAsFixed(3),
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'liters',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey[600], // ✅ TANPA const
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Explanation
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'What This Means',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This is the estimated total blood volume for a ${bloodVolumeData.gender.toLowerCase()} '
                    'with height ${bloodVolumeData.height?.toStringAsFixed(0) ?? '0'} cm '
                    'and weight ${bloodVolumeData.weight?.toStringAsFixed(0) ?? '0'} kg.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700], // ✅ TANPA const
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Success Message
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[100]!),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Result saved to Reports!\nYou can view it in the Reports tab.',
                      style: TextStyle(
                        color: Colors.green[800],
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Health Tips
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[100]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.health_and_safety, color: Colors.blue),
                      const SizedBox(width: 8),
                      const Text(
                        'Health Tips',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  _buildTipItem(
                    icon: Icons.water_drop,
                    title: 'Stay Well Hydrated',
                    description: 'Drink sufficient fluids daily, as dehydration can temporarily reduce your blood volume.',
                  ),
                  
                  const SizedBox(height: 16),
                  
                  _buildTipItem(
                    icon: Icons.restaurant,
                    title: 'Maintain Good Nutrition',
                    description: 'Ensure a balanced diet rich in iron and vitamin B12 to support healthy red blood cell production.',
                  ),
                  
                  const SizedBox(height: 16),
                  
                  _buildTipItem(
                    icon: Icons.fitness_center,
                    title: 'Regular Exercise',
                    description: 'Moderate exercise helps maintain healthy blood volume and circulation.',
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Buttons dengan 2 opsi
            Column(
              children: [
                // Button untuk kembali ke home
                ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.home),
                      SizedBox(width: 8),
                      Text('Back to Home'),
                    ],
                  ),
                ),
                
                const SizedBox(height: 12),
                
                // Button untuk calculate lagi
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.calculate),
                      SizedBox(width: 8),
                      Text('Calculate Again'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTipItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700], // ✅ TANPA const
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}