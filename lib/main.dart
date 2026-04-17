import 'package:chat_service_inai/services/auth/auth_gate.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat Service INAI',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4FAF8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1FAF9A),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF4FAF8),
          foregroundColor: Color(0xFF1B1B1B),
          elevation: 0,
        ),
      ),
      home: AuthGate(),
    );
  }
}