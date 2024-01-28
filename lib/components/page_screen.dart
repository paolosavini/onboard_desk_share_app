import 'package:flutter/material.dart';
import 'package:progetto_esame/components/dashed_line.dart';

class PageScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final int currentStep;

  const PageScreen({
    Key? key,
    required this.title,
    required this.subtitle,
    required this.currentStep,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Text(
                title,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              DashedLine(
                totalSteps: 4,
                currentStep: currentStep,
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
