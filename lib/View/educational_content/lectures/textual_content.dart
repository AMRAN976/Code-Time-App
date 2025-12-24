import 'package:flutter/material.dart';

class TextualContent extends StatelessWidget {
  const TextualContent({
    super.key,
    required this.isDarkMode,
    required this.lessonTitle,
    required this.textContent,
  });

  final bool isDarkMode;
  final String lessonTitle;
  final String textContent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius:
              const BorderRadius.all(Radius.circular(2)),
          color: isDarkMode
              ? const Color.fromARGB(82, 41, 55, 116)
              : Colors.white,
        ),
        child: ListView(
          children: [
            const SizedBox(height: 30),
            Text(
              lessonTitle,
              style: const TextStyle(
                fontFamily: 'Lyon Arabic Display',
                color: Color.fromRGBO(48, 128, 217, 1),
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 300,
                child: Text(
                  textContent,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}