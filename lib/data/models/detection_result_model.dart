import 'package:plant_disease_detector/domain/entities/detection_results.dart';

class DetectionResultModel extends DetectionResults {
  DetectionResultModel({
    required super.diseaseName,
  });

  factory DetectionResultModel.fromJson(Map<String, dynamic> json) {
    return DetectionResultModel(
      diseaseName: json['disease'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'disease': diseaseName,
    };
  }
}