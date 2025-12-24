// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';

class TextField_CodeTime extends StatelessWidget {
  final bool isenabled;

  const TextField_CodeTime({
    super.key,
    required this.Controller,
    // ignore: non_constant_identifier_names
    required this.label_text,
    required this.isenabled,
  });

  final TextEditingController Controller;

  final String label_text;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      enabled: isenabled,
      controller: Controller,
      style: TextStyle(
          color: isDarkMode ? Colors.white :const Color.fromARGB(255, 5, 23, 37)),
      decoration: InputDecoration(
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blue, width: 1)),
          focusColor: Colors.blue,
          hoverColor: Colors.blueAccent,
          labelText: label_text,
          border: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.blue, width: 1))),
      // ignore: unrelated_type_equality_checks
      obscureText: TextEditingController == "passwordController" ? true : false,
    );
  }
}
