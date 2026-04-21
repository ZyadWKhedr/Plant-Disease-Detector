import 'package:plant_disease_detector/domain/entities/detection_results.dart';

class DetectionResultModel extends DetectionResults {
  DetectionResultModel({
    required super.diseaseName,
    required super.confidence,
  });

  factory DetectionResultModel.fromJson(Map<String, dynamic> json) {
    return DetectionResultModel(
      diseaseName: json['disease_name'],
      confidence: json['confidence'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'disease_name': diseaseName,
      'confidence': confidence,
    };
  }
}