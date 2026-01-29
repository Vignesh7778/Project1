import 'package:flutter/foundation.dart';

class AppConstants {
  // Use 10.0.2.2 for Android Emulator, localhost for Web/iOS Simulator, 
  // or your machine's IP for physical device.
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8000';
    } else {
      // Return 10.0.2.2 for Android emulator access to host localhost
      return 'http://10.0.2.2:8000';
    }
  }
}
