import 'package:chat_service_inai/pages/home_page.dart';
import 'package:chat_service_inai/services/auth/auth_service.dart';
import 'package:chat_service_inai/services/auth/login_or_register.dart';
import 'package:flutter/material.dart';

class AuthGate extends StatelessWidget {
  AuthGate({super.key});

  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _authService.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return HomePage();
        } else {
          return LoginOrRegister();
        }
      },
    );
  }
}