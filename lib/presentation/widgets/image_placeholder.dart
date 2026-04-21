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
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.grey[400]!),
        ),
        child: const Icon(Icons.image, size: 100, color: Colors.grey),
      ),
    );
  }
}
