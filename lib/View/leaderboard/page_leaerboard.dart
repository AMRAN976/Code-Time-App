import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/leaderboard/widget_first.dart';
import 'package:flutter_application_4/View/leaderboard/widget_second.dart';


class PageLeaerboard extends StatelessWidget {
  final dynamic dataLeaerboard;
  const PageLeaerboard({
    super.key,
    required this.dataLeaerboard,
  });

  @override
  Widget build(BuildContext context) {
    Uint8List image1 =
        base64.decode(dataLeaerboard[1]['Image']);
     Uint8List image =
    base64.decode( dataLeaerboard[0]['Image']);   
    Uint8List image2 =
        base64.decode(dataLeaerboard[2]['Image']);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Expanded(
            flex: 3,
            child: SizedBox(
              height: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  WidgetFirst(
                    height: 110,width: 110,
                    name: dataLeaerboard[1]['name'],
                    image: image1,
                    score: dataLeaerboard[1]['TotalProgressStatus']=="0"?"1":dataLeaerboard[1]['TotalProgressStatus'], 
                    isDarkMode: isDarkMode),
                  WidgetFirst(
                    height: 140,width: 140,
                    name: dataLeaerboard[0]['name'],
                    image: image,
                    score: dataLeaerboard[0]['TotalProgressStatus']=="0"?"1":dataLeaerboard[0]['TotalProgressStatus'], 
                    isDarkMode: isDarkMode),
                  WidgetFirst(
                    height: 110,width: 110,
                    name: dataLeaerboard[2]['name'],
                    image: image2,
                    score: dataLeaerboard[2]['TotalProgressStatus']=="0"?"1":dataLeaerboard[2]['TotalProgressStatus'], 
                    isDarkMode: isDarkMode),
                ],
              ),
            ),
          ),
         dataLeaerboard[2]['TotalProgressStatus'] != "1"? 
          Expanded(
            flex: 8,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                itemCount: dataLeaerboard.length - 3,
                itemBuilder: (context, index) {
                  Uint8List image = base64.decode(dataLeaerboard[index+3]['Image']);
if (index < dataLeaerboard.length - 3) {
                  
   

                  // print(dataLeaerboard.length-3);
                 
                  return dataLeaerboard[index + 3]['TotalProgressStatus'] != "0"
                      ? WidgetSecond(image: image, dataLeaerboard: dataLeaerboard, isDarkMode: isDarkMode,index:index)
                      : Container();
                }  else {
        // التعامل مع الفهرس غير الصالح
        return Container();
      }
  }),
            ),
          ):Expanded(child: Container())
        ],
      ),
    );
  }
}
