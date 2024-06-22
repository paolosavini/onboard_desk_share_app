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

  //sign user up method
  void signUserUp() async {
    // provo a creare l'utente
    try {
      // controllo se le password coincidono
      if (passwordController.text == confirmPasswordController.text) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: emailController.text, password: passwordController.text);

        // Chiamata quando l'utente viene autenticato
        FirebaseAuth.instance.authStateChanges().listen((User? user) {
          if (user != null) {
            // Ottieni l'ID dell'utente appena registrato
            String userId = user.uid;

            // Crea un riferimento al nodo dell'utente nel database
            DatabaseReference userRef =
                database.ref().child('users').child(userId);

            // Popola i dati dell'utente nel nodo del database
            userRef.set({
              'email': user.email,
              //TODO Altri dati dell'utente se necessario
              //"name": "Nome Utente",
              //"profile_image": "url_immagine_profilo",
              //"friends": {
              //"friend_id_1": true,
            });
          }
        });
      } else {
        // mostro l'errore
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
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          // fix per l'errore di overlay della tastiera
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 50),

                //logo
                const Icon(
                  Icons.lock,
                  size: 50,
                ),

                const SizedBox(height: 50),

                // creiamo un account!
                Text(
                  'Creiamo un account!',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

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

                const SizedBox(height: 25),

                //sign in button
                MyButton(
                  text: "Registrati",
                  onTap: signUserUp,
                ),

                const SizedBox(height: 25),

                // oppure continua con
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

                const SizedBox(height: 25),

                // google + apple sign in buttons
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // google button
                    SquareTile(imagePath: 'lib/images/google.png'),

                    SizedBox(width: 25),

                    // apple button
                    SquareTile(imagePath: 'lib/images/apple.png')
                  ],
                ),

                const SizedBox(height: 40),

                //non sei registrato? registrati adesso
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
