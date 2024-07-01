import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:progetto_esame/pages/booking_details.dart';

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
                    return const Center(child: Text('Edifici non trovati'));
                  }

                  final edifici = snapshot.data!.docs;
                  return ListView.builder(
                    itemCount: edifici.length,
                    itemBuilder: (context, index) {
                      final edificio = edifici[index];
                      final nome = edificio['Nome'];
                      final id = edificio.id;
                      if (nome == null) {
                        return const Text('Edificio senza nome');
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: ElevatedButton(
                          onPressed: () {
                            bookingDetails.selectedBuildingId = id;
                            pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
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
