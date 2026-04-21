import 'package:flutter/material.dart';

import '../providers/plant_provider.dart';

class ImagePlaceholder extends StatelessWidget {
  final PlantProvider provider;
  const ImagePlaceholder({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 300,
        height: 300,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.green.withValues(alpha: 0.5),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        // --- THE LOGIC TO SHOW THE IMAGE ---
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: provider.selectedImage != null
              ? Image.file(
                  provider.selectedImage!,
                  fit: BoxFit
                      .cover, // This makes the image fill the square nicely
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image_search, size: 80, color: Colors.grey),
                    SizedBox(height: 10),
                    Text(
                      "Select a leaf to analyze",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
