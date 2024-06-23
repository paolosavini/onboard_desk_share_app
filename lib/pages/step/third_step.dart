import 'package:flutter/material.dart';
import 'package:progetto_esame/pages/booking_details.dart';

class ThirdStep extends StatelessWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const ThirdStep(
      {Key? key, required this.bookingDetails, required this.pageController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
        ],
      ),
    );
  }
}
