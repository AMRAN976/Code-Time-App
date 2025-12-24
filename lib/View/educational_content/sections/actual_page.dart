
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/View/educational_content/sections/dot.dart';
import 'package:flutter_application_4/View/educational_content/sections/sections_card.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';

class ScaffoldBuilder {
  final DataLoadedhome state;
  final List<String> images;
  final BuildContext context;

  ScaffoldBuilder(this.state, this.images, this.context);

  Scaffold buildScaffold() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    boxData!.put("Image", state.query4Data[0]['Image']);
    boxData!.put("name", state.query4Data[0]['name']);
    boxData!.put("email", state.query4Data[0]['email']);
    Uint8List image = base64.decode(boxData!.get("Image"));
    print(boxData!.get("name"));

    
    return Scaffold(
      appBar: AppBar(
        elevation: 0.04,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leadingWidth: 250,
        leading: InkWell(
          onTap: () {},
          child: Row(
            children: [
              const SizedBox(width: 10),
              Images(43, 43, false, imageMemory: image),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    " مرحبًا : ${state.query4Data[0]['name']}",
                    style: TextStyle(
                      color: isDarkMode ? Colors.white : const Color.fromRGBO(15, 46, 110, 1),
                      fontSize: 10,
                      fontFamily: 'Lyon Arabic Display',
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    "أتبع شغفك الآن",
                    style: TextStyle(
                      color: Colors.blue,
                      fontFamily: 'Lyon Arabic Display',
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Text(
                    "${state.query3Data[0]['rank']}",
                    style: const TextStyle(
                      color: Color.fromARGB(255, 48, 128, 215),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.leaderboard_outlined,
                    color: Color.fromARGB(255, 48, 128, 215),
                    size: 20,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Text(
                    "${state.query1Data[0]['DegreeSum']}",
                    style: const TextStyle(
                      color: Color.fromARGB(255, 48, 128, 215),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.gpp_good_outlined,
                    size: 20,
                    color: Color.fromARGB(255, 48, 128, 215),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          children: [
            Container(
              height: 0.2,
              color: isDarkMode ? const Color.fromARGB(78, 255, 255, 255) : const Color.fromARGB(80, 33, 149, 243),
            ),
            const SizedBox(height: 100),
            Expanded(
              flex: 5,
              child: PageView.builder(
                itemCount: state.query2Data.length,
                itemBuilder: (context, index) {
                  state.query2Data[index]['CategoriesID'] == state.query2Data[state.query2Data.length - 1]['CategoriesID']
                      ? boxData!.put("categorieIdNext", "00")
                      : boxData!.put("categorieIdNext", state.query2Data[index + 1]['CategoriesID']);
                  return SectionsCard(
                    id: state.query2Data[index]['CategoriesID'],
                    title: state.query2Data[index]['CategoriesName'],
                    image: images[index],
                    content: state.query2Data[index]['CategoriesContent'],
                    isOpen: state.query2Data[index]['status'],
                    isDarkMode: isDarkMode ? true : false,
                  );
                },
                onPageChanged: (value) {},
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(right: 150),
                scrollDirection: Axis.horizontal,
                itemCount: state.query2Data.length,
                itemBuilder: (context, index) {
                  return Center(
                    child: dot(index, 0),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
