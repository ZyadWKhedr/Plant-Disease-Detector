import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../domain/entities/detection_results.dart';
import '../../domain/repositories/plant_repository.dart';

class PlantRepositoryImpl implements PlantRepository {
  final String apiUrl =
      "https://zyadwael005-plant-disease-detector.hf.space/gradio_api/call/predict";

  @override
  Future<DetectionResults> detectDisease(File image) async {
    final client = http.Client();
    try {
      // 1. Convert to Base64
      final bytes = await image.readAsBytes();
      final String base64Image = base64Encode(bytes);

      // 2. Initiate the call to join the queue.
      // The API expects an ImageData object (not a bare base64 string).
      print("Joining queue at: $apiUrl");
      final callResponse = await client.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "data": [
            {
              "url": "data:image/jpeg;base64,$base64Image",
              "path": null,
              "orig_name": "image.jpg",
              "mime_type": "image/jpeg",
              "is_stream": false,
              "meta": {"_type": "gradio.FileData"},
            }
          ],
        }),
      );

      if (callResponse.statusCode != 200) {
        print("Queue Error Body: ${callResponse.body}");
        throw Exception("Failed to join queue: ${callResponse.statusCode}");
      }

      final String eventId = json.decode(callResponse.body)['event_id'];
      print("Event ID: $eventId");

      // 3. Listen to the SSE stream for the result.
      final streamUri = Uri.parse("$apiUrl/$eventId");
      print("Listening at: $streamUri");
      final request = http.Request('GET', streamUri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        throw Exception(
            "Failed to connect to stream: ${streamedResponse.statusCode}");
      }

      // Read the stream line by line.
      // Server uses event-typed SSE: "event: complete\ndata: [...]"
      String currentEvent = '';
      await for (var line in streamedResponse.stream
          .transform(utf8.decoder)
          .transform(const LineSplitter())) {
        print("SSE Line: $line");

        if (line.startsWith('event: ')) {
          currentEvent = line.substring(7).trim();
          print("SSE event: $currentEvent");
        } else if (line.startsWith('data: ')) {
          final String jsonData = line.substring(6).trim();
          if (jsonData.isEmpty) continue;

          if (currentEvent == 'complete') {
            // data is a JSON array of results
            final List<dynamic> resultList = json.decode(jsonData);
            if (resultList.isNotEmpty) {
              final String result = resultList[0].toString();
              return DetectionResults(diseaseName: result);
            } else {
              throw Exception("Server returned empty result list");
            }
          } else if (currentEvent == 'error') {
            throw Exception("Server error: $jsonData");
          }
          // Other events ('generating', etc.) are ignored.
        }
      }

      throw Exception("Stream closed without receiving result");
    } catch (e) {
      print("Flutter Error: $e");
      throw Exception("Detection Failed: $e");
    } finally {
      client.close();
    }
  }
}
