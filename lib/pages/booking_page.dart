import 'package:flutter/material.dart';
import 'package:progetto_esame/components/page_screen.dart';
import 'package:progetto_esame/pages/booking_details.dart';
import 'package:progetto_esame/pages/step/first_step.dart';
import 'package:progetto_esame/pages/step/second_step.dart';
import 'package:progetto_esame/pages/step/third_step.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({Key? key}) : super(key: key);

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final PageController _controller = PageController(initialPage: 0);

// Definisco gli elenchi dei titoli e sottotitoli per ogni step
  final List<String> stepTitles = [
    'Cosa vuoi prenotare?',
    'Seleziona la data e l\'ora',
    'Seleziona il posto',
    'Sommario prenotazione',
  ];

  final List<String> stepSubtitles = [
    'Seleziona cosa desideri prenotare',
    'Scegli la data e l\'orario desiderati',
    'Scegli il posto che preferisci',
    'Rivedi e conferma la tua prenotazione',
  ];

  int _currentPage = 0;
  BookingDetails bookingDetails = BookingDetails();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page!.round();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Utilizzo l'indice dello step attuale per ottenere titolo e sottotitolo dinamicamente
          PageScreen(
            title: stepTitles[_currentPage.toInt()],
            subtitle: stepSubtitles[_currentPage.toInt()],
            currentStep: _currentPage.round(),
          ),
          Expanded(
            child: PageView(
              controller: _controller,
              children: [
                FirstStep(
                    bookingDetails: bookingDetails,
                    pageController: _controller),
                SecondStep(
                    bookingDetails: bookingDetails,
                    pageController: _controller),
                ThirdStep(
                    bookingDetails: bookingDetails,
                    pageController: _controller),
                const Text('StepPage4', style: TextStyle(fontSize: 20)),
              ],
            ),
          ),
          const SizedBox(height: 20)
        ],
      ),
    );
  }
}
