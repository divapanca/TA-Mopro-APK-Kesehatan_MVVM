import 'package:flutter/material.dart';
import '../models/bmi_data.dart';

class BMIResultScreen extends StatelessWidget {
  final BMIData bmiData;
  
  const BMIResultScreen({
    Key? key,
    required this.bmiData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bmi = bmiData.bmi ?? 0;
    String category = 'Normal Weight';
    Color categoryColor = Colors.green;
    
    if (bmi < 18.5) {
      category = 'Underweight';
      categoryColor = Colors.orange;
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      category = 'Normal Weight';
      categoryColor = Colors.green;
    } else if (bmi >= 25 && bmi <= 29.9) {
      category = 'Overweight';
      categoryColor = Colors.orange;
    } else {
      category = 'Obesity';
      categoryColor = Colors.red;
    }
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Body Mass Index'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: categoryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your Body Mass Index is',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    bmi.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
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
            
            // BMI Scale
            _buildBMIScale(bmi),
            
            const SizedBox(height: 32),
            
            // BMI Categories
            _buildBMICategories(),
            
            const SizedBox(height: 32),
            
            // Advice
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Health Advice',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _getBMIAdvice(bmi),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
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
                    foregroundColor: Colors.blue,
                    side: const BorderSide(color: Colors.blue),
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
  
  Widget _buildBMIScale(double currentBMI) {
    final List<Map<String, dynamic>> bmiRanges = [
      {'label': 'Underweight', 'min': 0, 'max': 18.5, 'color': Colors.orange},
      {'label': 'Normal', 'min': 18.5, 'max': 25, 'color': Colors.green},
      {'label': 'Overweight', 'min': 25, 'max': 30, 'color': Colors.orange},
      {'label': 'Obesity', 'min': 30, 'max': 40, 'color': Colors.red},
    ];
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'BMI Scale',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Stack(
            children: [
              Row(
                children: bmiRanges.map((range) {
                  return Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: range['color'].withOpacity(0.3),
                        border: Border(
                          right: range != bmiRanges.last
                              ? BorderSide(color: Colors.grey[300]!)
                              : BorderSide.none,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              
              // Current BMI Indicator
              Positioned(
                left: (currentBMI / 40) * 100 - 1,
                child: Column(
                  children: [
                    Container(
                      width: 2,
                      height: 30,
                      color: Colors.black,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        currentBMI.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('0', style: TextStyle(fontSize: 12)),
            Text('20', style: TextStyle(fontSize: 12)),
            Text('25', style: TextStyle(fontSize: 12)),
            Text('30', style: TextStyle(fontSize: 12)),
            Text('40+', style: TextStyle(fontSize: 12)),
          ],
        ),
      ],
    );
  }
  
  Widget _buildBMICategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'BMI Categories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        _buildCategoryItem('Underweight', '< 18.5', Colors.orange),
        _buildCategoryItem('Normal weight', '18.5 - 24.9', Colors.green),
        _buildCategoryItem('Overweight', '25.0 - 29.9', Colors.orange),
        _buildCategoryItem('Obesity class I', '30.0 - 34.9', Colors.red),
        _buildCategoryItem('Obesity class II', '35.0 - 39.9', Colors.red[800]!),
        _buildCategoryItem('Extreme Obesity', '40.0+', Colors.red[900]!),
      ],
    );
  }
  
  Widget _buildCategoryItem(String label, String range, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Text(
            range,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
  
  String _getBMIAdvice(double bmi) {
    if (bmi < 18.5) {
      return 'You are underweight. Consider increasing your calorie intake with healthy foods and consult with a nutritionist for proper guidance.';
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      return 'Your weight is in the normal range. Maintain your current healthy lifestyle with balanced diet and regular exercise.';
    } else if (bmi >= 25 && bmi <= 29.9) {
      return 'You are overweight. Consider reducing calorie intake and increasing physical activity. Consult with a healthcare professional for personalized advice.';
    } else {
      return 'You are in the obesity range. It is recommended to consult with a healthcare professional for a comprehensive weight management plan including diet, exercise, and lifestyle changes.';
    }
  }
}