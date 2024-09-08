import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Otteniamo l'utente autenticato
    User user = FirebaseAuth.instance.currentUser!;

    // Dati hardcoded
    const String profileImagePath =
        'lib/images/mario_rossi.png'; // Percorso immagine
    const String userName = 'Mario Rossi'; // Nome fittizio
    const String matricola = '745040'; // Matricola fittizia
    const String tipoCorso =
        'Corso di Laurea Magistrale Biennale'; // Tipo corso
    const String corsoStudio =
        'INFORMATICA E INNOVAZIONE DIGITALE'; // Corso di studio

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Il mio profilo',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            label: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.white, // Colore bianco per il testo
              ),
            ),
            icon: const Icon(
              Icons.logout,
              color: Colors.white, // Colore bianco per l'icona
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // Foto profilo
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(profileImagePath),
              ),
              const SizedBox(height: 20),
              // Nome utente
              const Text(
                userName,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              // Email utente
              Text(
                user.email!,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              // Divider per separare le informazioni
              const Divider(
                thickness: 2,
              ),
              const SizedBox(height: 20),
              // Matricola
              _buildInfoRow(Icons.perm_identity, 'Matricola', matricola),
              const SizedBox(height: 20),
              // Tipo di Corso
              _buildInfoRow(Icons.book, 'Tipo di Corso', tipoCorso),
              const SizedBox(height: 20),
              // Corso di Studio
              _buildInfoRow(Icons.school, 'Corso di Studio', corsoStudio),
              const SizedBox(height: 30),
              // Divider per separare le sezioni
              const Divider(
                thickness: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Funzione di aiuto per creare righe di informazioni
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(
          icon,
          size: 30,
          color: Colors.grey[700],
        ),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
