import 'package:flutter/material.dart';
import 'package:progetto_esame/components/time_combobox.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class SecondoStep extends StatefulWidget {
  const SecondoStep({Key? key}) : super(key: key);

  @override
  State<SecondoStep> createState() => _SecondoStepState();
}

class _SecondoStepState extends State<SecondoStep> {
  String? startTime;
  String? endTime;

  @override
  Widget build(BuildContext context) {
    // Ottieni la larghezza dello schermo
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Prima riga: Widget calendario
          Expanded(
            child: SfCalendar(
              view: CalendarView.month,
              showDatePickerButton: true,
              minDate: DateTime.now(),
              onSelectionChanged: (date) {
                //TODO
              },
            ),
          ),
          const SizedBox(height: 20),
          // Seconda riga: 2 combobox con testo sopra
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  const Text('Orario Inizio'),
                  const SizedBox(height: 8),
                  TimeComboBox(
                    onChanged: (String? newValue) {
                      setState(() {
                        startTime = newValue;
                      });
                    },
                  ),
                ],
              ),
              Column(
                children: [
                  const Text('Orario Fine'),
                  const SizedBox(height: 8),
                  TimeComboBox(
                    onChanged: (String? newValue) {
                      setState(() {
                        endTime = newValue;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),
          // Terza riga: Pulsante ricerca
          SizedBox(
            // Utilizza il 90% della larghezza dello schermo
            width: screenWidth * 0.8,
            child: ElevatedButton(
              onPressed: () {
                // TODO Azione da eseguire quando si preme il pulsante di ricerca
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                    vertical: 15), // Altezza del pulsante
              ),
              child: const Text(
                'Ricerca',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black, // Colore del testo
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
