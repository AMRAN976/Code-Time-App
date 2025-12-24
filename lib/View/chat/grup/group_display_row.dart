import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/View/chat/conversation/conversation_page.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/utils/date_helpers.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';

// ignore: must_be_immutable
class GroupDisplayRow extends StatelessWidget {
  final BuildContext context; 
  final bool state; 
  final String name; 
   final String massge;
  final String data; 
  final String massgeCont; 
  final String grupID;
  String? image;
   GroupDisplayRow(
     this.context,
     this.state, 
     this.name, 
     this.massge, 
     this.data, 
     this.massgeCont, 
     this.grupID,
    {super.key, this.image,}
  );

  

  @override
  Widget build(BuildContext context) {
    String finalMassge;
  String finalDate;
    Uint8List imagea;
    if (image! == "test") {
      imagea = base64.decode(boxData!.get("Image"));
    } else {
      imagea = base64.decode(image!);
    }
    
    if (massge == "test") {
      finalMassge = "aaa";
    } else {
      finalMassge = massge;
    }
   
    if (data == "") {
      finalDate = "00:00";
    } else {
      finalDate = formatTime(data);
    }
    return InkWell(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ChatRoomPageq(nameChat: name,
                     grupId: grupID,imagea:imagea)
            )
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 15.0, right: 8.0, left: 8.0),
        child: Column(
          children: [
            Row(
              children: [
                Images(50,50,false,imageMemory: imagea,
                ),
                const SizedBox(
                  width: 20,
                ),
                SizedBox(
                  width: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                          alignment: Alignment.centerRight,
                          child: Text(
                            name,
                            style: const TextStyle(
                              fontSize: 15,
                            ),
                          )),
                      Container(
                          alignment: Alignment.centerRight,
                          child: Text(
                            finalMassge,
                            style: const TextStyle(fontSize: 12),
                          )),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        finalDate,
                        style: const TextStyle(fontSize: 10),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      state == true
                          ? massgeCont != "0"
                              ? Container(
                                  height: 20,
                                  width: 20,
                                  decoration: const BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(50)),
                                      color: Colors.blue),
                                  child: Center(
                                    child: Text(
                                      massgeCont,
                                      style: const TextStyle(
                                          fontSize: 10, color: Colors.white),
                                    ),
                                  ),
                                )
                              : Container()
                          : Container()
                      // Icon(Icons.expand_circle_down,color: Colors.green,size: 22,),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 7,
            ),
            Container(
              height: 0.1,
              color: const Color.fromARGB(85, 0, 0, 0),
            ),
          ],
        ),
      ),
    );
  }
}