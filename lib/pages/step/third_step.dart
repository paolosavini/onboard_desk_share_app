import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:progetto_esame/pages/booking_details.dart';
import 'package:progetto_esame/pages/step/building_details_page.dart';

class ThirdStep extends StatelessWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const ThirdStep({
    super.key,
    required this.bookingDetails,
    required this.pageController,
  });

  // Funzione per ottenere il flusso di edifici filtrato
  Stream<QuerySnapshot> _getEdificiStream() {
    String filterField;

    if (bookingDetails.itemType == 'Sala riunioni') {
      filterField = 'Sale';
    } else if (bookingDetails.itemType == 'Scrivania') {
      filterField = 'Scrivanie';
    } else {
      // Se il tipo di prenotazione non è né 'Sala riunioni' né 'Scrivania', ritorna tutti gli edifici
      return FirebaseFirestore.instance.collection('edifici').snapshots();
    }

    return FirebaseFirestore.instance
        .collection('edifici')
        .where(filterField,
            isGreaterThan: 0) // Filtro per edifici che hanno il campo non vuoto
        .snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            /*
            Text(
              'Tipo di prenotazione: ${bookingDetails.itemType}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              'Data selezionata: ${bookingDetails.selectedDate?.toLocal().toString().split(' ')[0]}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              'Orario Inizio: ${bookingDetails.startTime}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              'Orario Fine: ${bookingDetails.endTime}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),*/
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _getEdificiStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No buildings found'));
                  }

                  final edifici = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: edifici.length,
                    itemBuilder: (context, index) {
                      final edificio = edifici[index];
                      final nome = edificio['Nome'];
                      final id = edificio.id;
                      if (nome == null) {
                        return const Text('Unnamed building');
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    BuildingDetailsPage(buildingId: id),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            // Altezza del pulsante
                            padding: const EdgeInsets.symmetric(vertical: 30),
                          ),
                          child: Text(nome),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
