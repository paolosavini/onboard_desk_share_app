import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:progetto_esame/pages/phone_layout.dart'; // rinominato
import 'package:progetto_esame/pages/tablet_pc_layout.dart'; // nuovo layout
import 'package:progetto_esame/pages/login_or_register_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ottiene la larghezza dello schermo
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // L'utente è loggato
          if (snapshot.hasData) {
            // Se la larghezza è maggiore di 600px, usa il layout tablet/PC
            if (screenWidth > 600) {
              return const TabletPcLayout();
            } else {
              // Altrimenti usa il layout mobile
              return const PhoneLayout();
            }
          }

          // L'utente NON è loggato
          else {
            return const LoginOrRegisterPage();
          }
        },
      ),
    );
  }
}
