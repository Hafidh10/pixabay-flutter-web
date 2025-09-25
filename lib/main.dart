// Entry point of flutter app
import 'package:flutter/material.dart';
import 'package:responsive_pixabay_flutter_web_app/app.dart';
import 'package:dynamic_path_url_strategy/dynamic_path_url_strategy.dart';

Future<void> main() async {
  // Ensure that widgets are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetX Local storage

  // Remove the '#' from the URL in Flutter web
  setPathUrlStrategy();
  // Main App
  runApp(const MyApp());
}
