
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/utils/date_helpers.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';

class Messages extends StatelessWidget {
  final String message;
  final String date;
  final bool isSent;
  final Uint8List image;
  final String name;
  const Messages(
      {super.key,
      required this.message,
      required this.date,
      required this.isSent, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
   
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    String adjustedTime = extractTime(date);
    // Uint8List imeg =base64.decode(boxData!.get("Image"));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
      child: Column(
        crossAxisAlignment:
            isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment:
                isSent ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: <Widget>[
              if (!isSent)
                Images(45,45,false,imageMemory: image),
              if (isSent)
                const SizedBox(
                  width: 20,
                ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0),
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: isSent
                        ? isDarkMode
                            ? const Color.fromARGB(183, 33, 149, 243)
                            : Colors.blue
                        : const Color.fromARGB(225, 238, 238, 238),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(10),
                      bottomLeft:
                          isSent ? Radius.zero : const Radius.circular(10),
                      topRight: const Radius.circular(10),
                      bottomRight:
                          isSent ? const Radius.circular(10) : Radius.zero,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        name,
                        style: TextStyle(
                          fontSize: 9,
                            color: isSent ? Colors.white : Colors.black),
                      ),
                      Text(
                        message,
                        style: TextStyle(
                            color: isSent ? Colors.white : Colors.black),
                      ),
                      Container(
                        width: 100,
                        margin: const EdgeInsets.only(right: 170),
                        alignment: Alignment.centerLeft,
                        child: Text(
                          adjustedTime,
                          style: TextStyle(
                              color: isSent ? Colors.white : Colors.black),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (isSent == false)
                const SizedBox(
                  width: 20,
                ),
              if (isSent)
                Images(45,45,false,imageMemory: image),
            ],
          ),
        ],
      ),
    );
  }
}
