import 'package:flutter/material.dart';

class CurveOnRight extends CustomPainter {
  int? stat;
  CurveOnRight(
    this.stat,
  );
  @override
  void paint(Canvas canvas, Size size) {
    // Layer 1

    Paint paintFill = Paint()
      ..color = stat == 1
          ? Colors.lightBlue
          : const Color.fromARGB(255, 199, 208, 219)
      ..style = PaintingStyle.fill
      ..strokeWidth = size.width * 0.00
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;

    Path path_0 = Path();
    path_0.moveTo(size.width * 0.0746300, size.height * 0.6002600);
    path_0.lineTo(size.width * 0.0743700, size.height * 1.0018800);
    path_0.lineTo(size.width * -0.0006700, size.height * 1.0010200);
    path_0.lineTo(size.width * -0.0002500, size.height * 0.4510400);
    path_0.lineTo(size.width * 0.9243900, size.height * 0.4505400);
    path_0.lineTo(size.width * 0.9243500, size.height * -0.0002000);
    path_0.lineTo(size.width, size.height * 0.0018800);
    path_0.lineTo(size.width, size.height * 0.6018800);
    path_0.lineTo(size.width * 0.0746300, size.height * 0.6002600);
    path_0.close();

    canvas.drawPath(path_0, paintFill);

    // Layer 1

    Paint paintStroke = Paint()
      ..color = const Color.fromARGB(255, 255, 255, 255)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.00
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;

    canvas.drawPath(path_0, paintStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

class CurveOnLeft extends CustomPainter {
  int? stat;
  CurveOnLeft(
    this.stat,
  );
  @override
  void paint(Canvas canvas, Size size) {
    // Layer 1

    Paint paintFill = Paint()
      ..color = stat == 1
          ? const Color.fromARGB(213, 3, 168, 244)
          : const Color.fromARGB(255, 199, 208, 219)
      ..style = PaintingStyle.fill
      ..strokeWidth = size.width * 0.00
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;

    Path path_0 = Path();
    path_0.moveTo(size.width * 0.9253700, size.height * 0.6002600);
    path_0.lineTo(size.width * 0.9256300, size.height * 1.0018800);
    path_0.lineTo(size.width * 1.0006700, size.height * 1.0010200);
    path_0.lineTo(size.width * 1.0002500, size.height * 0.4510400);
    path_0.lineTo(size.width * 0.0756100, size.height * 0.4505400);
    path_0.lineTo(size.width * 0.0756500, size.height * -0.0002000);
    path_0.lineTo(0, size.height * 0.0018800);
    path_0.lineTo(0, size.height * 0.6018800);
    path_0.lineTo(size.width * 0.9253700, size.height * 0.6002600);
    path_0.close();

    canvas.drawPath(path_0, paintFill);

    // Layer 1

    Paint paintStroke = Paint()
      ..color = const Color.fromARGB(255, 255, 255, 255)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.00
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;

    canvas.drawPath(path_0, paintStroke);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
