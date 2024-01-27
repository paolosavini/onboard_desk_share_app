import 'package:flutter/material.dart';
import 'package:progetto_esame/components/bottom_buttons.dart';
import 'package:progetto_esame/components/step_progress.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final PageController _controller = PageController(initialPage: 0);
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page!;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prenotiamo!'),
        centerTitle: true,
        titleSpacing: NavigationToolbar
            .kMiddleSpacing, // Regola la spaziatura del titolo per centrarlo
      ),
      body: Column(
        children: [
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: StepProgress(currentStep: _currentPage, steps: 4),
          ),
          Expanded(
            child: PageView(
              controller: _controller,
              children: const [
                //PageScreen(title: 'Title', subTitle: 'Subtitle', pathImage: 'images/google.png')
                Text('Step Page 1'),
                Text('Step Page 2'),
                Text('Step Page 3'),
                Text('Step Page 4')
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: BottomButtons(pageController: _controller),
          ),
          const SizedBox(
            height: 40,
          )
        ],
      ),
    );
  }
}
