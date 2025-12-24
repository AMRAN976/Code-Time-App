import 'package:flutter/material.dart';

class ImagLogin extends StatelessWidget {
  const ImagLogin({
    super.key, required this.height,
      
  });
  final double height;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
        child: Stack(
          children: [
            Image.asset(
              "assets/imiges/authentication/Codo.jpg",
              height: 370,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
             const Positioned(
              top: 95, // يمكنك تعديل هذا الرقم لتغيير موضع النص
              left: 0,
              right: 0,
              child: Text(
                '< كود تايم  >',
                textAlign: TextAlign.center,
                style:  TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
              ),
            ),
          ],
         ),
       );
  }
}