import 'package:flutter/material.dart';
import 'package:plant_disease_detector/data/datasource/plant_repository_impl.dart';
import 'package:provider/provider.dart';
import 'domain/use_cases/detect_disease_usecase.dart';
import 'presentation/providers/plant_provider.dart';
import 'presentation/pages/home_page.dart';

void main() {
  // 1. Initialize the Data Source / Repository
  final plantRepository = PlantRepositoryImpl();

  // 2. Initialize the Use Case with the Repository
  final detectDiseaseUseCase = DetectDiseaseUseCase(plantRepository);

  runApp(
    MultiProvider(
      providers: [
        // 3. Inject the UseCase into the Provider
        ChangeNotifierProvider(
          create: (_) => PlantProvider(detectDiseaseUseCase: detectDiseaseUseCase),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Plant Disease Detector',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}