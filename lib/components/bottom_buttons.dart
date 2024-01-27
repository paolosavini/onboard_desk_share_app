import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomButtons extends StatelessWidget {
  const BottomButtons({Key? key, required this.pageController})
      : super(key: key);

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton(
          onPressed: () {
            pageController.previousPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.ease);
          },
          style: ElevatedButton.styleFrom(
              foregroundColor: Colors.transparent,
              backgroundColor: Get.theme.primaryColor,
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: CircleBorder(
                  side: BorderSide(color: Get.theme.primaryColor))),
          child: const SizedBox(
            height: 50,
            width: 50,
            child: Icon(Icons.arrow_back,
                color: Color.fromARGB(255, 255, 255, 255)),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            pageController.nextPage(
                duration: const Duration(milliseconds: 500),
                curve: Curves.ease);
          },
          style: ElevatedButton.styleFrom(
              foregroundColor: Get.theme.primaryColor,
              backgroundColor: Get.theme.primaryColor,
              elevation: 0,
              shadowColor: Colors.transparent,
              shape: CircleBorder(
                  side: BorderSide(color: Get.theme.primaryColor))),
          child: const SizedBox(
            height: 50,
            width: 50,
            child: Icon(Icons.arrow_forward,
                color: Color.fromARGB(255, 255, 255, 255)),
          ),
        ),
      ],
    );
  }
}
