import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:progetto_esame/pages/booking_details.dart';
import 'package:progetto_esame/components/time_combobox.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class SecondStep extends StatefulWidget {
  final BookingDetails bookingDetails;
  final PageController pageController;

  const SecondStep(
      {super.key, required this.bookingDetails, required this.pageController});

  @override
  State<SecondStep> createState() => _SecondStepState();
}

class _SecondStepState extends State<SecondStep> {
  DateTime? selectedDate;
  String? startTime;
  String? endTime;

  final List<String> allTimeOptions =
      List.generate(12, (index) => '${index + 8}:00');
  List<String> startTimeOptions = [];
  List<String> endTimeOptions = [];

  @override
  void initState() {
    super.initState();
    // Valori predefiniti
    startTime = '08:00';
    endTime = '09:00';
    _updateStartTimeOptions(endTime!);
    _updateEndTimeOptions(startTime!);
  }

  void _updateStartTimeOptions(String selectedEndTime) {
    int endHour = int.parse(selectedEndTime.split(':')[0]);
    setState(() {
      startTimeOptions = allTimeOptions.where((time) {
        int hour = int.parse(time.split(':')[0]);
        return hour < endHour;
      }).toList();
      if (!startTimeOptions.contains(startTime)) {
        startTime = startTimeOptions.first;
      }
    });
  }

  void _updateEndTimeOptions(String selectedStartTime) {
    int startHour = int.parse(selectedStartTime.split(':')[0]);
    setState(() {
      endTimeOptions = allTimeOptions.where((time) {
        int hour = int.parse(time.split(':')[0]);
        return hour > startHour;
      }).toList();
      if (!endTimeOptions.contains(endTime)) {
        endTime = endTimeOptions.first;
      }
    });
  }

  void _showErrorMessage(String message) {
    Flushbar(
      message: message,
      backgroundColor: Colors.red,
      messageColor: Colors.white,
      duration: const Duration(seconds: 3),
      flushbarPosition: FlushbarPosition.TOP,
      icon: const Icon(
        Icons.error,
        color: Colors.white,
      ),
    ).show(context);
  }

  @override
  Widget build(BuildContext context) {
    // Ottengo la larghezza dello schermo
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
                setState(() {
                  selectedDate = date.date;
                });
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
                    timeOptions: startTimeOptions,
                    initialValue: startTime,
                    onChanged: (String? newValue) {
                      setState(() {
                        startTime = newValue;
                        _updateEndTimeOptions(newValue!);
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
                    timeOptions: endTimeOptions,
                    initialValue: endTime,
                    onChanged: (String? newValue) {
                      setState(() {
                        endTime = newValue;
                        _updateStartTimeOptions(newValue!);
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
            // Utilizza il 80% della larghezza dello schermo
            width: screenWidth * 0.8,
            child: ElevatedButton(
              onPressed: () {
                if (selectedDate == null &&
                    startTime == null &&
                    endTime == null) {
                  _showErrorMessage('Compila tutti i campi prima di procedere');
                } else if (selectedDate == null) {
                  _showErrorMessage(
                      'Seleziona la data per la tua prenotazione');
                } else {
                  widget.bookingDetails.selectedDate = selectedDate;
                  widget.bookingDetails.startTime = startTime;
                  widget.bookingDetails.endTime = endTime;
                  // Naviga al passo successivo
                  widget.pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut);
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'Ricerca',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
