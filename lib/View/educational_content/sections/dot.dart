
import 'package:flutter/material.dart';

Center dot(int r, int m) {
  return Center(
    child: Container(
      margin: const EdgeInsets.all(5),
      height: 6,
      width: r == m ? 16.0 : 6.9,
      decoration: BoxDecoration(
        color: r == m ? Colors.blue : const Color.fromRGBO(196, 214, 233, 1),
        borderRadius: BorderRadius.circular(3),
      ),
    ),
  );
}
