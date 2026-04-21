import 'dart:io';

import 'package:plant_disease_detector/domain/entities/detection_results.dart';
import 'package:plant_disease_detector/domain/repositories/plant_repository.dart';

class DetectDiseaseUseCase {
  final PlantRepository repository;

  DetectDiseaseUseCase({required this.repository});

  Future<DetectionResults> execute(File image) async {
    return await repository.detectDisease(image);
  }
}