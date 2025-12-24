
import 'package:flutter/material.dart';

class MapCard extends StatelessWidget {
  final String state;
  const MapCard({
    super.key, required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90, height: 100,
      decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius:
              const BorderRadius.all(
                  Radius.circular(5)),
          border: Border(
            bottom: BorderSide(
                color: state =="1"?const Color.fromARGB(213, 3, 168, 244)
                 :state =="2"?const Color.fromARGB(255, 3, 168, 244)
                :const Color.fromARGB(155,199, 208, 219),
                width: 20),
            left: BorderSide(
                color: state =="1"?
                 const Color.fromARGB(213, 3, 168, 244)
                 :state =="2"?const Color.fromARGB(255, 3, 168, 244)
                :const Color.fromARGB(155,199, 208, 219),
                width: 3),
            right: BorderSide(
                color: state=="1"?
                 const Color.fromARGB(213, 3, 168, 244)
                 :state =="2"?const Color.fromARGB(255, 3, 168, 244)
                :const Color.fromARGB(155,199, 208, 219),
                width: 3),
            top: BorderSide(
                color: state=="1"?
                 const Color.fromARGB(213, 3, 168, 244)
                 :state =="2"?const Color.fromARGB(255, 3, 168, 244)
                :const Color.fromARGB(155,199, 208, 219),
                width: 3),
          )),
      child: Center(
        child: state =='1'
            ? const Icon(
                Icons.task_alt,
                color: Colors.blue,
              )
            : state =='2'
                ? const Icon(
                    Icons.play_arrow_outlined,
                    color: Colors.blue,
                    size: 40,
                  )
                : const Icon(
                    Icons.lock_outline,
                    color: Color.fromARGB(255,199,208,219),
                  ),
      ),
    );
  }
}
