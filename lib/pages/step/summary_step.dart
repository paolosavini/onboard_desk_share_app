import 'package:flutter/material.dart';
import 'package:progetto_esame/pages/booking_details.dart';

class SummaryStep extends StatelessWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const SummaryStep({
    super.key,
    required this.bookingDetails,
    required this.pageController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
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
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Logica per confermare la prenotazione
              },
              child: const Text('Conferma Prenotazione'),
            ),
          ],
        ),
      ),
    );
  }
}
