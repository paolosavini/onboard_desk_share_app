import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late User user; // Variabile per l'utente autenticato
  late DatabaseReference userRef; // Riferimento al nodo utente nel database
  String profileImageUrl = ''; // URL immagine profilo (placeholder per ora)
  String userName = ''; // Nome utente da Firebase Realtime Database
  Map<String, dynamic> friends = {}; // Lista amici

  @override
  void initState() {
    super.initState();
    user = FirebaseAuth.instance.currentUser!;
    _loadUserProfile();
  }

  // Carica il profilo dell'utente dal database Firebase
  void _loadUserProfile() async {
    userRef = FirebaseDatabase.instance.ref().child('users').child(user.uid);

    // Recupera i dati dal database
    final snapshot = await userRef.get();
    if (snapshot.exists) {
      final userData = snapshot.value as Map<dynamic, dynamic>;
      setState(() {
        profileImageUrl = userData['profile_image'] ?? 'url_default_image';
        userName = userData['name'] ?? 'Nome Utente';
        friends = userData['friends'] ?? {};
      });
    }
  }

  void signUserOut() {
    FirebaseAuth.instance.signOut();
  }

  void addFriend(String userId, String friendId) async {
    // Aggiungi l'ID dell'amico alla lista amici dell'utente
    DatabaseReference userRef =
        FirebaseDatabase.instance.ref().child('users').child(userId);
    await userRef.child('friends').child(friendId).set(true);

    // Aggiungi l'ID dell'utente alla lista amici dell'amico
    DatabaseReference friendRef =
        FirebaseDatabase.instance.ref().child('users').child(friendId);
    await friendRef.child('friends').child(userId).set(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Il mio profilo',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton.icon(
            onPressed: signUserOut,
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
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Foto profilo
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
            const SizedBox(height: 10),
            // Nome utente
            Text(
              userName,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            // Email utente
            Text(
              user.email!,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            // Lista amici o attività recenti
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('Amici'),
              subtitle: Text('${friends.length} amici'),
              onTap: () {
                // Naviga alla lista amici
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Impostazioni account'),
              onTap: () {
                // Naviga alle impostazioni
              },
            ),
          ],
        ),
      ),
    );
  }
}
