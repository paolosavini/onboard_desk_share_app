import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:progetto_esame/pages/booking_details.dart';

class SummaryStep extends StatefulWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;
  final Function onNavigateToPage;

  const SummaryStep({
    super.key,
    required this.bookingDetails,
    required this.pageController,
    required this.onNavigateToPage,
  });

  @override
  State<SummaryStep> createState() => _SummaryStepState();
}

class _SummaryStepState extends State<SummaryStep> {
  // Funzione per confermare la prenotazione e salvare i dati in Firestore
  Future<void> confermaPrenotazione() async {
    try {
      // Recupero l'utente corrente
      User? user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        // Se non c'è alcun utente autenticato, mostra un errore
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Nessun utente autenticato!'),
          ),
        );
        return;
      }

      // Recupero l'UID dell'utente
      String uid = user.uid;

      // Recupero l'istanza di Firestore
      CollectionReference prenotazioni =
          FirebaseFirestore.instance.collection('prenotazioni');

      // Aggiungo un nuovo documento nella raccolta 'prenotazioni'
      await prenotazioni.add({
        'Data': widget.bookingDetails.selectedDate
                ?.toIso8601String()
                .split('T')[0] ??
            '',
        'Edificio': widget.bookingDetails.selectedBuildingName ?? '',
        'Fine': widget.bookingDetails.endTime ?? '',
        'Inizio': widget.bookingDetails.startTime ?? '',
        'Tipologia': widget.bookingDetails.itemType ?? '',
        'Utente': uid, // Salva l'UID dell'utente
      });

      // Controllo se il widget è ancora montato prima di mostrare il messaggio di successo
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.blue,
          content: Row(
            children: [
              Icon(
                Icons.thumb_up,
                color: Colors.white,
              ),
              SizedBox(
                width: 20,
              ),
              Text('Prenotazione confermata con successo!'),
            ],
          ),
        ),
      );

      // Naviga alla home_page utilizzando il callback
      // 0 è l'indice della prima step page nel PageView
      widget.onNavigateToPage();
    } catch (e) {
      // Mostra un errore se qualcosa va storto
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error, color: Colors.white),
              const SizedBox(
                width: 20,
              ),
              Text('Errore durante la conferma della prenotazione: $e'),
            ],
          ),
          backgroundColor: Colors.blue,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ottengo la larghezza dello schermo
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  const TextSpan(
                    text: 'Tipo di prenotazione: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextSpan(
                    text: widget.bookingDetails.itemType,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  const TextSpan(
                    text: 'Data selezionata: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextSpan(
                    text: widget.bookingDetails.selectedDate
                        ?.toLocal()
                        .toString()
                        .split(' ')[0],
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  const TextSpan(
                    text: 'Dalle: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextSpan(
                    text: widget.bookingDetails.startTime,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  const TextSpan(
                    text: 'Alle: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextSpan(
                    text: widget.bookingDetails.endTime,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  const TextSpan(
                    text: 'Edificio: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextSpan(
                    text: widget.bookingDetails.selectedBuildingName,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  const TextSpan(
                    text: 'Indirizzo: ',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  TextSpan(
                    text: widget.bookingDetails.selectedBuildingAddress,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Center(
              child: SizedBox(
                // Utilizza il 80% della larghezza dello schermo
                width: screenWidth * 0.8,
                child: ElevatedButton(
                  onPressed: () async {
                    // Chiamo la funzione per confermare la prenotazione
                    await confermaPrenotazione();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Conferma Prenotazione',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
