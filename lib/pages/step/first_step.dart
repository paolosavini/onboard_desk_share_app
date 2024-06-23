import 'package:flutter/material.dart';
import 'package:progetto_esame/pages/booking_details.dart';

class FirstStep extends StatelessWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const FirstStep(
      {Key? key, required this.bookingDetails, required this.pageController})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ottengo la larghezza dello schermo
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            // Utilizza il 90% della larghezza dello schermo
            width: screenWidth * 0.9,
            child: ElevatedButton(
              onPressed: () {
                bookingDetails.itemType = 'Scrivania';
                // Naviga al passo successivo
                pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut);
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                // Altezza del pulsante
                padding: const EdgeInsets.symmetric(vertical: 30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Scrivania',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  // Spazio vuoto per separare il testo dall'immagine
                  const SizedBox(width: 10),
                  Image.asset(
                    'lib/images/desk.png',
                    fit: BoxFit.cover,
                    width: 30,
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            // Utilizza il 90% della larghezza dello schermo
            width: screenWidth * 0.9,
            child: ElevatedButton(
              onPressed: () {
                bookingDetails.itemType = 'Sala riunioni';
                // Naviga al passo successivo
                pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut);
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                // Altezza del pulsante
                padding: const EdgeInsets.symmetric(vertical: 30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Sala riunioni',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  // Spazio vuoto per separare il testo dall'immagine
                  const SizedBox(width: 10),
                  Image.asset(
                    'lib/images/meeting-room.png',
                    fit: BoxFit.cover,
                    width: 30,
                    height: 30,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
