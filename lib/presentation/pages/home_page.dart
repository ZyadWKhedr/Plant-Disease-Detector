import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plant_provider.dart';
import '../widgets/action_buttons.dart';
import '../widgets/image_placeholder.dart';
import '../widgets/results_card_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🌿 Plant Doctor"), centerTitle: true),
      body: Consumer<PlantProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                // --- IMAGE DISPLAY AREA ---
                ImagePlaceholder(provider: provider),

                const SizedBox(height: 30),

                // --- LOADING & RESULTS ---
                if (provider.isLoading)
                  const CircularProgressIndicator()
                else if (provider.errorMessage != null)
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      provider.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  )
                else if (provider.detectionResults != null)
                  ResultCard(results: provider.detectionResults!),

                const SizedBox(height: 30),

                // --- BUTTONS ---
                ActionButtons(provider: provider),
              ],
            ),
          );
        },
      ),
    );
  }
}
