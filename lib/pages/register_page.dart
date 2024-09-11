import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:progetto_esame/components/my_button.dart';
import 'package:progetto_esame/components/my_textfield.dart';
import 'package:progetto_esame/components/square_tile.dart';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // text editing controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Creazione di un riferimento al database Firebase Realtime
  final FirebaseDatabase database = FirebaseDatabase.instance;

  void signUserUp() async {
    // Provo a creare l'utente
    try {
      // Controllo se le password coincidono
      if (passwordController.text == confirmPasswordController.text) {
        // Creo un nuovo utente con email e password
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
                email: emailController.text, password: passwordController.text);

        // Ottiene l'utente registrato
        User? user = userCredential.user;

        if (user != null) {
          // Ottieni l'ID dell'utente appena registrato
          String userId = user.uid;

          // Crea un riferimento al nodo dell'utente nel database
          DatabaseReference userRef =
              database.ref().child('users').child(userId);

          // Popola i dati dell'utente nel nodo del database
          await userRef.set({
            'email': user.email,
            "name": user.email!.split('@')[0],
            "profile_image": "",
            "friends": {},
            'created_at': DateTime.now().toIso8601String(),
          });
        }
      } else {
        // Mostro l'errore
        errorMessage("Le password non coincidono!");
      }
    } on FirebaseAuthException catch (e) {
      // EMAIL GIA' UTILIZZATA
      if (e.code == 'email-already-in-use') {
        errorMessage('Questa email è già utilizzata per un altro account!');
      }
      // EMAIL NON VALIDA
      else if (e.code == 'invalid-email') {
        errorMessage("L'indirizzo email non è valido!");
      }
      // PASSWORD DEBOLE
      else if (e.code == 'weak-password') {
        errorMessage("La password deve contenere almeno 6 caratteri!");
      }
      // ERRORE GENERICO NELLE CREDENZIALI
      else {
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
    // Otteniamo la larghezza dello schermo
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
                  'Creiamo un account!',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                // SizedBox per email, password e conferma password che si adatta alla larghezza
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

                      const SizedBox(height: 10),

                      // conferma password textfield
                      MyTextField(
                        controller: confirmPasswordController,
                        hintText: 'Conferma Password',
                        obscureText: true,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // pulsante "Registrati"
                SizedBox(
                  width: screenWidth < 600
                      ? double.infinity
                      : maxWidth, // Usa una larghezza massima su desktop
                  child: MyButton(
                    text: "Registrati",
                    onTap: signUserUp,
                  ),
                ),

                const SizedBox(height: 25),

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
                        child: Divider(thickness: 0.5, color: Colors.grey[400]),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Bottoni di accesso tramite Google e Apple
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Google button
                    SquareTile(imagePath: 'lib/images/google.png'),

                    SizedBox(width: 25),

                    // Apple button
                    SquareTile(imagePath: 'lib/images/apple.png'),
                  ],
                ),

                const SizedBox(height: 30),

                // Sezione per il login se l'utente ha già un account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Hai già un account?',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: widget.onTap,
                      child: const Text(
                        'Accedi ora',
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
