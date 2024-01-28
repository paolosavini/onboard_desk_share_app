import 'package:flutter/material.dart';

class DashedLine extends StatelessWidget {
  final int totalSteps;
  final int currentStep;
  final Color activeColor;
  final Color inactiveColor;
  final double lineWidth;
  final double lineHeight;

  const DashedLine({
    Key? key,
    required this.totalSteps,
    required this.currentStep,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.grey,
    this.lineWidth = 4,
    this.lineHeight = 4,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalSteps, (index) {
        return Expanded(
          child: Container(
            height: lineHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(lineHeight / 2),
              color: currentStep >= index ? activeColor : inactiveColor,
            ),
            margin: EdgeInsets.symmetric(horizontal: index != 0 ? 8 : 0),
          ),
        );
      }),
    );
  }
}
