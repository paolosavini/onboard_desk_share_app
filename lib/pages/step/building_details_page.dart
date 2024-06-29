import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BuildingDetailsPage extends StatelessWidget {
  final String buildingId;

  const BuildingDetailsPage({super.key, required this.buildingId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dettagli dell\'edificio'),
      ),
      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection('edifici')
            .doc(buildingId)
            .get(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text('Edificio non trovato'));
          }

          var buildingData = snapshot.data!.data() as Map<String, dynamic>;
          var nome = buildingData['Nome'];
          var indirizzo = buildingData['Indirizzo'];
          var piani = buildingData['Piani'];
          var sale = buildingData['Sale'];
          var scrivanie = buildingData['Scrivanie'];
          var piantinaUrl = buildingData['PiantinaUrl'];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Edificio: $nome', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),
                Text('Indirizzo: $indirizzo',
                    style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text('Piani: $piani', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text('Sale: $sale', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),
                Text('Scrivanie: $scrivanie',
                    style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 20),
                piantinaUrl != null
                    ? Image.network(piantinaUrl)
                    : const Text('Piantina non disponibile'),
              ],
            ),
          );
        },
      ),
    );
  }
}
