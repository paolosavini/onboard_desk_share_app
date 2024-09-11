import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:progetto_esame/components/my_button.dart';
import 'package:progetto_esame/components/my_textfield.dart';
import 'package:progetto_esame/components/square_tile.dart';

class LoginPage extends StatefulWidget {
  final Function()? onTap;
  const LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // text editing controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  //sign user in method
  void signUserIn() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailController.text, password: passwordController.text);
    } on FirebaseAuthException catch (e) {
      // EMAIL NON VALIDA
      if (e.code == 'invalid-email') {
        // mostro l'errore
        errorMessage("L'indirizzo email non è valido");
      }

      // EMAIL ERRATA
      else if (e.code == 'user-not-found') {
        // mostro l'errore
        errorMessage('Email errata');
      }

      // PASSWORD ERRATA
      else if (e.code == 'wrong-password') {
        // mostro l'errore
        errorMessage('Password errata');
      }

      // ERRORE GENERICO NELLE CREDENZIALI
      else {
        // mostro l'errore
        errorMessage("Credenziali non valide. Verifica l'email e la password.");
      }
    }
  }

  // Message popup che mostra l'errore
  void errorMessage(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.red[900],
          title: Center(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Ottengo la larghezza dello schermo
    final screenWidth = MediaQuery.of(context).size.width;

    // Impostiamo un valore massimo per la larghezza del campo di testo e del pulsante
    double maxWidth = 800.0;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // Logo
                Center(
                  child: Image.asset(
                    'lib/images/logo_uni.png',
                  ),
                ),

                const SizedBox(height: 40),

                // Testo di benvenuto
                Text(
                  'Bentornato, ci sei mancato!',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                // SizedBox per email e password che si adatta alla larghezza
                SizedBox(
                  width: screenWidth < 600
                      ? double.infinity
                      : maxWidth, // Usa una larghezza massima su desktop
                  child: Column(
                    children: [
                      // email textfield
                      MyTextField(
                        controller: emailController,
                        hintText: 'Email',
                        obscureText: false,
                      ),

                      const SizedBox(height: 10),

                      // password textfield
                      MyTextField(
                        controller: passwordController,
                        hintText: 'Password',
                        obscureText: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // pulsante "Accedi"
                SizedBox(
                  width: screenWidth < 600
                      ? double.infinity
                      : maxWidth, // Usa una larghezza massima su desktop
                  child: MyButton(
                    text: "Accedi",
                    onTap: signUserIn,
                  ),
                ),

                const SizedBox(height: 30),

                // Sezione "Oppure continua con"
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 0.5,
                          color: Colors.grey[400],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Oppure continua con',
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          thickness: 0.5,
                          color: Colors.grey[400],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // bottoni google e apple
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // google button
                    SquareTile(imagePath: 'lib/images/google.png'),

                    SizedBox(width: 25),

                    // apple button
                    SquareTile(imagePath: 'lib/images/apple.png'),
                  ],
                ),

                const SizedBox(height: 30),

                // Sezione per la registrazione
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Non sei registrato?',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: const Text(
                        'Registrati adesso',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
