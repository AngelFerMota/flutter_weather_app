import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  try {
    await dotenv.load();
  } catch (e) {
    // Handle missing .env file gracefully
    debugPrint('Warning: .env file not found, using dart-define values');
  }
  
  runApp(
    const ProviderScope(
      child: WeatherApp(),
    ),
  );
}
