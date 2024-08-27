import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:progetto_esame/pages/main_layout.dart';
import 'package:progetto_esame/pages/login_or_register_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // l'utente è loggato
          if (snapshot.hasData) {
            return const MainLayout();
          }

          // l'utente NON è loggato
          else {
            return const LoginOrRegisterPage();
          }
        },
      ),
    );
  }
}
