import 'package:flutter/material.dart';
import 'package:progetto_esame/components/page_screen.dart';
import 'package:progetto_esame/pages/booking_details.dart';
import 'package:progetto_esame/pages/step/first_step.dart';
import 'package:progetto_esame/pages/step/second_step.dart';
import 'package:progetto_esame/pages/step/third_step.dart';
import 'package:progetto_esame/pages/step/building_details_step.dart';
import 'package:progetto_esame/pages/step/summary_step.dart';

class BookingPage extends StatefulWidget {
  final Function onNavigateToPage;

  const BookingPage({super.key, required this.onNavigateToPage});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final PageController _controller = PageController(initialPage: 0);

// Definisco gli elenchi dei titoli e sottotitoli per ogni step
  final List<String> stepTitles = [
    'Cosa vuoi prenotare?',
    'Seleziona la data e l\'ora',
    'Seleziona l\'edificio',
    'Dettagli dell\'edificio',
    'Sommario prenotazione',
  ];

  final List<String> stepSubtitles = [
    'Seleziona cosa desideri prenotare',
    'Scegli la data e l\'orario desiderati',
    'Scegli il posto che preferisci',
    'Visualizza i dettagli dell\'edificio',
    'Ricontrolla e conferma la tua prenotazione',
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

  void _goToPreviousStep() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 40),
          // Utilizzo l'indice dello step attuale per ottenere titolo e sottotitolo dinamicamente
          PageScreen(
            title: stepTitles[_currentPage.toInt()],
            subtitle: stepSubtitles[_currentPage.toInt()],
            currentStep: _currentPage.round(),
            totalSteps: 5,
            onBackPressed: _currentPage > 0 ? _goToPreviousStep : null,
          ),
          Expanded(
            child: PageView(
              controller: _controller,
              // Disabilito lo swipe
              physics: const NeverScrollableScrollPhysics(),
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
                BuildingDetailsStep(
                    bookingDetails: bookingDetails,
                    pageController: _controller),
                SummaryStep(
                  bookingDetails: bookingDetails,
                  pageController: _controller,
                  onNavigateToPage: widget.onNavigateToPage,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20)
        ],
      ),
    );
  }
}
