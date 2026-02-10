import 'package:flutter/material.dart';
import 'package:mizan_app/features/splash/presentation/screens/spalsh_screen.dart';

class MizanApp extends StatelessWidget {
  const MizanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        
      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}