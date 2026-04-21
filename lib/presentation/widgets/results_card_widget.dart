// Sub-widget for the Result Card
import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final dynamic results; // Replace 'dynamic' with your DetectionResults class
  const ResultCard({super.key, required this.results});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Text("Diagnosis Result", style: TextStyle(fontWeight: FontWeight.bold)),
            const Divider(),
            Text(
              results.diseaseName.replaceAll("_", " "),
              style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
