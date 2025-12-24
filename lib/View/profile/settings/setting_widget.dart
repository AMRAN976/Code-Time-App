import 'package:flutter/material.dart';

rowSetting(String nameSetting, IconData iconSetting, bool isDarkMode) {
  return  Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              iconSetting,
              color: isDarkMode
                  ? const Color.fromARGB(255, 255, 255, 255)
                  :const  Color.fromARGB(255, 12, 116, 201),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              nameSetting,
              style: TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    ],
  );
}

class LinSpese extends StatelessWidget {
  const LinSpese({
    super.key,
    required this.isDarkMode,
  });

  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: isDarkMode
          ? const Color.fromARGB(78, 255, 255, 255)
          : const Color.fromARGB(80, 33, 149, 243),
      height: 0.2,
    );
  }
}


