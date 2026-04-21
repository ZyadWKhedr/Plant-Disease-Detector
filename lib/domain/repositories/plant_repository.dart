import 'dart:io';

import 'package:plant_disease_detector/domain/entities/detection_results.dart';

abstract class PlantRepository {
  Future<DetectionResults> detectDisease(File image);
}