import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:plant_disease_detector/data/models/detection_result_model.dart';
import 'package:plant_disease_detector/domain/entities/detection_results.dart';
import 'package:plant_disease_detector/domain/repositories/plant_repository.dart';

class PlantRepositoryImpl implements PlantRepository {
  // Use your specific Hugging Face Space URL
  final String apiUrl =
      "https://zyadwael005-plant-disease-detector.hf.space/run/predict";

  @override
  Future<DetectionResults> detectDisease(File image) async {
    try {
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl));

      // Attach the image file
      request.files.add(await http.MultipartFile.fromPath('file', image.path));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return DetectionResultModel.fromJson(data);
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Failed to connect to server: $e");
    }
  }
}
