import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../domain/entities/detection_results.dart';
import '../../domain/repositories/plant_repository.dart';

class PlantRepositoryImpl implements PlantRepository {
  final String apiUrl =
      "https://zyadwael005-plant-disease-detector.hf.space/+/api/predict";

  @override
  Future<DetectionResults> detectDisease(File image) async {
    try {
      // 1. Convert to Base64
      final bytes = await image.readAsBytes();
      final String base64Image = base64Encode(bytes);

      // 2. Prepare the Gradio JSON payload
      // Gradio expects a 'data' array. The image needs the data-uri prefix.
      final Map<String, dynamic> payload = {
        "data": ["data:image/jpeg;base64,$base64Image"],
      };

      // 3. Send via standard POST
      // Inside your PlantRepositoryImpl
      final response = await http
          .post(
            Uri.parse(apiUrl),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({
              "data": ["data:image/jpeg;base64,$base64Image"],
            }),
          )
          .timeout(
            const Duration(seconds: 15),
          ); // Reduce from 45 to 15 for testing

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        // Gradio response check
        if (data.containsKey('data') && data['data'].isNotEmpty) {
          final String result = data['data'][0];
          return DetectionResults(diseaseName: result);
        } else {
          throw Exception("Unexpected response format from Hugging Face");
        }
      } else {
        // Log the body to see why it failed (e.g., Space sleeping)
        print("Server Error Body: ${response.body}");
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Flutter Error: $e");
      throw Exception("Connection Failed: $e");
    }
  }
}
