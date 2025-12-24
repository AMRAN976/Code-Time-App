


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class ButtonCodeTime extends StatelessWidget {
  final VoidCallback? functiona;
  final String title;
  final double height;
  final double width;
  const ButtonCodeTime({super.key, this.functiona, required this.title, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: functiona, // التأكد من استدعاء الوظيفة بشكل صحيح
      child: Container(
        height: height,
        width: width,
        decoration: const BoxDecoration(
          color: Colors.blue,
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
                fontFamily: 'Lyon Arabic Display',
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}


 