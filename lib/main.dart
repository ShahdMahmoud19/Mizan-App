import 'package:flutter/material.dart';
import 'package:mizan_app/features/auth/data/models/hive_model.dart';
import 'package:mizan_app/mizan_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveModel().init();
  runApp(const MizanApp());
}
