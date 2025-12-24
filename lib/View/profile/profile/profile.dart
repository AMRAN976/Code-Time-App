import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/View/educational_content/lectures/result_page.dart';
import 'package:flutter_application_4/View/profile/no_concte/no_concte.dart';
import 'package:flutter_application_4/View/profile/profile/edit_profile.dart';
import 'package:flutter_application_4/View/profile/settings/settings.dart';
import 'package:flutter_application_4/View/profile/settings/show_bottom_sheet.dart';

import 'package:flutter_application_4/bloc/Data/Data_state.dart';
import 'package:flutter_application_4/bloc/Data/profile_cubit.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cubit = context.read<ProfileCubit>();
    cubit.viewDateProfile("${boxData!.get("userId")}", boxData!.get("LanguageID"));
    
    return Scaffold(
        appBar: AppBar(
          title: InkWell(
            onTap: () {
              
            },
            child: const Text(
              "الملف الشخصي",
              style: TextStyle(
                fontFamily: 'Lyon Arabic Display',
                color: Colors.blue,
                fontSize: 17,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          actions: [
            InkWell(
              onTap: () {
             
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const Settings()));    
              },
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(
                  Icons.settings,
                  color: Colors.blue,
                ),
              ),
            )
          ],
        ),
        body: BlocBuilder<ProfileCubit, DataState>(builder: (context, state) {
          if (state is DataLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is DataLoaded2) {
            Uint8List image =base64.decode(boxData!.get("Image"));
            return Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Column(children: [
                  Stack(children: [
                    Container(
                      height: 0.2,
                      color: isDarkMode
                          ? const Color.fromARGB(78, 255, 255, 255)
                          : const Color.fromARGB(80, 33, 149, 243),
                    ),
                    Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.only(left: 7, right: 7),
                        child: Column(children: [
                          Container(
                              padding: const EdgeInsets.only(
                                  top: 20, left: 5, right: 5),
                              width: MediaQuery.of(context).size.width,
                              child: Column(children: [
                                Container(
                                    height: 112,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).cardColor,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(10)),
                                    ),
                                    child: Column(children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 10.0, right: 10, top: 7),
                                        child: Row(
                                          children: [
                                             Images(45,45,false,imageMemory: image),
                                            const SizedBox(
                                              width: 10,
                                            ),
                                            Text(
                                              "${state.query3Data[0][0]['name']}",
                                              textAlign: TextAlign.end,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayLarge,
                                            ),
                                            Expanded(
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: IconButton(
                                                  onPressed: () {
                                                    print("object");
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                EdetProfil()));
                                                    // EdetProfil
                                                  },
                                                  icon: const Icon(
                                                    Icons.mode_edit_outlined,
                                                    color: Colors.blue,
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        color: const Color.fromRGBO(
                                            108, 177, 255, 0.555),
                                        height: 1,
                                        width: 350,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 10.0,
                                          right: 10,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  "${state.query2Data[0]['rank']}",
                                                  style: TextStyle(
                                                    color: isDarkMode
                                                        ? Colors.white
                                                        : Colors.blue,
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 15,
                                                ),
                                                Icon(
                                                  Icons.leaderboard_outlined,
                                                  size: 25,
                                                  color: isDarkMode
                                                      ? Colors.white
                                                      : Colors.blue,
                                                  weight: 100,
                                                ),
                                              ],
                                            ),
                                            Container(
                                              color: const Color.fromRGBO(
                                                  108, 177, 255, 0.555),
                                              width: 1,
                                              height: 45,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  "${state.query3Data[0][0]['DegreeSum']}",
                                                  style: TextStyle(
                                                    color: isDarkMode
                                                        ? Colors.white
                                                        : Colors.blue,
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 15,
                                                ),
                                                Icon(
                                                  Icons.emoji_events_outlined,
                                                  size: 25,
                                                  color: isDarkMode
                                                      ? Colors.white
                                                      : Colors.blue,
                                                  weight: 100,
                                                ),
                                               
                                              ],
                                            ),
                                            Container(
                                              color: const Color.fromRGBO(
                                                  108, 177, 255, 0.555),
                                              width: 1,
                                              height: 45,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  "${state.query3Data[1][0]['DegreeLanguageSum']}",
                                                  style: TextStyle(
                                                    color: isDarkMode
                                                        ? Colors.white
                                                        : Colors.blue,
                                                    fontSize: 20,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 15,
                                                ),
                                                Icon(
                                                  Icons.gpp_good_outlined,
                                                  size: 25,
                                                  color: isDarkMode
                                                      ? Colors.white
                                                      : Colors.blue,
                                                  weight: 100,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                    ])),
                              ])),
                        ]))
                  ]),
                  Expanded(
                      child: Container(
                    padding: const EdgeInsets.all(10.0),
                    width: 400,
                    // color: const Color.fromARGB(255, 255, 255, 255),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 10,
                        ),
                        Expanded(
                          flex: 5,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Theme.of(context).cardColor,
                            ),
                            child: ListView.builder(
                              itemCount: state.query1Data.length,
                              itemBuilder: (context, index) {
                                Uint8List imeg = base64.decode(
                                    state.query1Data[index]['language_imeg']);
                                var Avreg = calculatePercentage(
                                    int.parse(state.query1Data[index]
                                        ['completed_lessons']),
                                    int.parse(state.query1Data[index]
                                        ['total_lessons']));
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Image.memory(
                                            imeg,
                                            height: 43,
                                            width: 43,
                                         
                                          ),
                                          // const SizedBox(
                                          // height: 40,
                                          // ),
                                          Expanded(
                                              child: Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8.0),
                                            child: Text(
                                              state.query1Data[index]
                                                  ['language_name'],
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displayLarge,
                                            ),
                                          )),
                                          CustomPaint(
                                            painter: PieChartPainter(
                                                Avreg, 100, 5, true),
                                            child: Container(
                                                height: 35,
                                                width: 35,
                                                margin: const EdgeInsets.only(
                                                    top: 25),
                                                child: Center(
                                                  child: Column(
                                                    children: [
                                                      Text(
                                                        "$Avreg%",
                                                        style: TextStyle(
                                                            color: isDarkMode
                                                                ? Colors.white
                                                                : Colors.blue,
                                                            fontSize: 10),
                                                      ),
                                                      const SizedBox(
                                                        height: 20,
                                                      )
                                                    ],
                                                  ),
                                                )),
                                          ),
                                        ],
                                      ),
                                      index < 4
                                          ? Container(
                                              color: const Color.fromARGB(
                                                  118, 153, 197, 250),
                                              height: 1,
                                              width: 350,
                                            )
                                          : Container()
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 15,
                        ),
                        InkWell(
                          onTap: () {
                             customShowBottomSheet(context,false);
                          },
                          child: Container(
                            height: 65,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(10)),
                              color: Theme.of(context).cardColor,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "محرر أكواد",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge,
                                  ),
                                ),
                                Image.asset(
                                  'assets/imiges/CodaEdtore/CodaEdtore1.png',
                                  height: 40,
                                  width: 40,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
                ]));
          } else if (state is DataError) {
            Theme.of(context).brightness == Brightness.dark;
            return NoConcte(
              isDarkMode: isDarkMode,
              padding: 7,
            );
          } else {
            
            return const Center(child: Text('Something went wrong!'));
          }
        }));
  }
}

int calculatePercentage(int number, int total) {
  if (total == 0) return 0; // تجنب القسمة على الصفر
  return ((number / total) * 100).toInt();
}

