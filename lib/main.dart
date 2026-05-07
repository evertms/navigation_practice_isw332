import 'package:flutter/material.dart';
import 'app.dart';
import 'di/dependency_injection.dart';

void main() {
  // Initialize Dependency Injection
  DI.init();
  
  runApp(const MyApp());
}
