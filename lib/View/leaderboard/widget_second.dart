
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';

class WidgetSecond extends StatelessWidget {
  const WidgetSecond({
    super.key,
    required this.image,
    required this.dataLeaerboard,
    required this.isDarkMode, required this.index,
  });

  final Uint8List image;
  final dynamic dataLeaerboard;
  final bool isDarkMode;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Row(
            children: [
              const SizedBox(
                width: 10,
              ),
              Text("${index+3}"),
              const SizedBox(
                width: 20,
              ),
              Images(50,50,false,imageMemory: image),
              const SizedBox(
                width: 20,
              ),
              Expanded(
                  child: Text(
                dataLeaerboard[index+3]['name'],
                style: TextStyle(
                  color: isDarkMode
                      ? Colors.white
                      : const Color.fromARGB(255, 17, 52, 80),
                  fontFamily: 'Lyon Arabic Display',
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              )),
              const SizedBox(
                width: 30,
              ),
              Text(
                "XP ${dataLeaerboard[index + 3]['TotalProgressStatus']}",
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(
                width: 10,
              )
            ],
          ),
          const SizedBox(
            height: 7,
          ),
          index != dataLeaerboard.length - 4
              ? Container(
                  color:
                      const Color.fromARGB(110, 33, 149, 243),
                  height: 0.5,
                  width: 350,
                  padding: const EdgeInsets.only(
                      top: 15, bottom: 35),
                )
              : Container(),
          const SizedBox(
            height: 10,
          )
        ],
      );
  }
}