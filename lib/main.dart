import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import semua ViewModels
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/profile_viewmodel.dart';
import 'viewmodels/bmi_viewmodel.dart';
import 'viewmodels/calories_viewmodel.dart';
import 'viewmodels/blood_volume_viewmodel.dart';
import 'viewmodels/ideal_weight_viewmodel.dart';

// Import Screen
import 'views/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // 🔥 REGISTER SEMUA VIEWMODEL DISINI 🔥
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
        ChangeNotifierProvider(create: (_) => ProfileViewModel()),
        ChangeNotifierProvider(create: (_) => BMIViewModel()),
        ChangeNotifierProvider(create: (_) => CaloriesViewModel()),
        ChangeNotifierProvider(create: (_) => BloodVolumeViewModel()),
        ChangeNotifierProvider(create: (_) => IdealWeightViewModel()),
      ],
      child: MaterialApp(
        title: 'Kesehatan',
        debugShowCheckedModeBanner: false, // Hilangkan debug banner
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily: 'Roboto', // Font default
        ),
        home: const HomeScreen(),
      ),
    );
  }
}