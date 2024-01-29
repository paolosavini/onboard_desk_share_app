import 'package:flutter/material.dart';

class StepPage1 extends StatelessWidget {
  const StepPage1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Ottieni la larghezza dello schermo
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(
            width: screenWidth *
                0.9, // Utilizza il 90% della larghezza dello schermo
            child: ElevatedButton(
              onPressed: () {
                // Azione da eseguire quando si preme il pulsante per la scrivania
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                    vertical: 30), // Altezza del pulsante
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Testo
                  const Text(
                    'Scrivania',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black, // Colore del testo
                    ),
                  ),
                  // Spazio vuoto per separare il testo dall'immagine
                  const SizedBox(width: 10),
                  // Immagine come sfondo sul lato destro
                  Image.asset(
                    'lib/images/desk.png',
                    fit: BoxFit.cover,
                    width: 30, // Larghezza dell'immagine
                    height: 30, // Altezza dell'immagine
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: screenWidth *
                0.9, // Utilizza il 90% della larghezza dello schermo
            child: ElevatedButton(
              onPressed: () {
                // Azione da eseguire quando si preme il pulsante per la scrivania
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                    vertical: 30), // Altezza del pulsante
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Testo
                  const Text(
                    'Sala riunioni',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.black, // Colore del testo
                    ),
                  ),
                  // Spazio vuoto per separare il testo dall'immagine
                  const SizedBox(width: 10),
                  // Immagine come sfondo sul lato destro
                  Image.asset(
                    'lib/images/meeting-room.png', // Inserisci il percorso dell'immagine
                    fit: BoxFit.cover,
                    width: 30, // Larghezza dell'immagine
                    height: 30, // Altezza dell'immagine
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
