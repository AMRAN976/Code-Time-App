import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';

class WidgetFirst extends StatelessWidget {
  const WidgetFirst({
    super.key,
    required this.image,
    required this.isDarkMode,
    required this.height,
    required this.width,
    required this.name,
    required this.score,
  });

  final Uint8List image;
  final bool isDarkMode;
  final double height;
  final double width;
  final String name;
  final String score;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Images(height, width, false, imageMemory: image),
            Positioned(
                bottom: 0,
                right: 12,
                child: Column(
                  children: [
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                          border: Border.all(color: Colors.white, width: 2),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50)),
                          color: Colors.blue),
                      child: Center(
                        child: Text(
                          score,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                )),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Text(
          name,
          style: TextStyle(
            color: isDarkMode
                ? Colors.white
                : const Color.fromARGB(255, 17, 52, 80),
            fontFamily: 'Lyon Arabic Display',
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        )
      ],
    );
  }
}
