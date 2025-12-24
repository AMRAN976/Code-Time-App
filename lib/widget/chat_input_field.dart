
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatInputField extends StatelessWidget {
  const ChatInputField({
    super.key,
    required this.massge,
    required this.isDarkMode,
    required this.functiona,
  });

  final TextEditingController massge;
  final bool isDarkMode;
  
  final VoidCallback functiona;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: CupertinoTextField(
        controller: massge,
        placeholder: 'أكتب رسالة',
        style: TextStyle(
          color: isDarkMode?Colors.white:const Color.fromARGB(255, 5, 23, 37)
        ),
        decoration: BoxDecoration(
            border: Border.all(
              width: 0.5,
              color: const Color.fromARGB(255, 193, 217, 224),
            ),
            borderRadius:
                const BorderRadius.all(Radius.circular(5))),
        padding: const EdgeInsets.all(12),
        suffix: IconButton(
            onPressed: functiona,
            icon: const Icon(Icons.send)),
      ),
    );
  }
}