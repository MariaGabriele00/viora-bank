import 'package:flutter/material.dart';
import 'package:viora_bank/app/app.dart';
import 'package:viora_bank/app/dependency_injection/dependency_injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const VioraBankApp());
}
