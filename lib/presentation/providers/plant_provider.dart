import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/detection_results.dart';
import '../../domain/use_cases/detect_disease_usecase.dart';

class PlantProvider extends ChangeNotifier {
  final DetectDiseaseUseCase detectDiseaseUseCase;

  PlantProvider({required this.detectDiseaseUseCase});

  // --- PRIVATE STATE ---
  File? _selectedImage;
  DetectionResults? _detectionResults;
  bool _isLoading = false;
  String? _errorMessage;

  // --- GETTERS ---
  File? get selectedImage => _selectedImage;
  DetectionResults? get detectionResults => _detectionResults;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // --- ACTIONS ---

  /// Updates the image in the UI and triggers the analysis
  Future<void> setImageAndDetect(File image) async {
    _selectedImage = image;
    _detectionResults = null; // Clear old results for a new scan
    _errorMessage = null;
    _isLoading = true;
    notifyListeners(); // Immediate update to show the image and loader

    try {
      // We pass the stored image to the use case
      _detectionResults = await detectDiseaseUseCase.execute(_selectedImage!);
    } catch (e) {
      _errorMessage = _cleanErrorMessage(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clears the current state (useful for a 'Start Over' button)
  void clearAll() {
    _selectedImage = null;
    _detectionResults = null;
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

  /// User-friendly error formatting
  String _cleanErrorMessage(String error) {
    if (error.contains("SocketException")) {
      return "Unable to connect to server. Please check your internet or API status.";
    }
    return "An unexpected error occurred. Please try again.";
  }
}