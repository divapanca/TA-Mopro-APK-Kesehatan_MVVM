import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/ideal_weight_viewmodel.dart';
import 'ideal_weight_result_screen.dart';

class IdealWeightScreen extends StatelessWidget {
  const IdealWeightScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => IdealWeightViewModel(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ideal Weight'),
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: Consumer<IdealWeightViewModel>(
          builder: (context, viewModel, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.man,
                          size: 60,
                          color: Colors.green,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Ideal Weight',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Gender Selection
                  _buildSectionTitle('Gender'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _buildGenderButton(
                          label: 'Male',
                          isSelected: viewModel.idealWeightData.gender == 'Male',
                          onTap: () => viewModel.setGender('Male'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildGenderButton(
                          label: 'Female',
                          isSelected: viewModel.idealWeightData.gender == 'Female',
                          onTap: () => viewModel.setGender('Female'),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Age Input (Optional)
                  _buildSectionTitle('Age (Optional)'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter age',
                        suffixText: 'years',
                      ),
                      onChanged: (value) {
                        final age = int.tryParse(value);
                        if (age != null) {
                          viewModel.setAge(age);
                        }
                      },
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Height Input
                  _buildSectionTitle('Height (cm)'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: TextField(
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter height',
                        suffixText: 'cm',
                      ),
                      onChanged: (value) {
                        final height = double.tryParse(value);
                        if (height != null) {
                          viewModel.setHeight(height);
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
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red[100]!),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              viewModel.error!,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  
                  // Buttons
                  Row(
                    children: [
                      // Reset Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            viewModel.reset();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[300],
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Reset'),
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      // Calculate Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final result = await viewModel.calculateIdealWeight();
                            if (result != null) {
                              // Data sudah otomatis disimpan di viewmodel
                              
                              // Tampilkan pesan sukses
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Ideal weight calculation saved to reports!'),
                                  backgroundColor: Colors.green,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              
                              // Navigate ke result screen
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => IdealWeightResultScreen(
                                    idealWeightData: result,
                                  ),
                                ),
                              );
                            } else if (viewModel.error != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(viewModel.error!),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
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
                              : const Text('Calculate'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
  
  Widget _buildGenderButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[300]!,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}