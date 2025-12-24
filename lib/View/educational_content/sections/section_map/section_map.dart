import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/educational_content/lectures/lectures.dart';
import 'package:flutter_application_4/View/educational_content/sections/section_map/curve_map.dart';
import 'package:flutter_application_4/View/educational_content/sections/section_map/map_card.dart';
import 'package:flutter_application_4/View/welcoming_page/my_home_page.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_application_4/bloc/Data/cubit/lesson_cubit.dart';  // تأكد من استيراد الملف الصحيح
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SectionMap extends StatelessWidget {
  final String sectionId;
  final String sectionName;
  const SectionMap({super.key, required this.sectionId, required this.sectionName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LessonCubit()..dataLecther(sectionId, boxData!.get("userId")),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: WillPopScope(
          onWillPop: () async {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => MyHomePage()),
              (Route<dynamic> route) => false,
            );
            return false;
          },
          child: Scaffold(
            appBar: AppBar(
              leading: IconButton(
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MyHomePage()));
                  },
                  icon: const Icon(
                    Icons.close,
                    color: Color.fromRGBO(48, 128, 217, 1),
                  )),
              centerTitle: true,
              title: Text(
                "${boxData!.get("languageName")} : $sectionName",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              elevation: 0.1,
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            ),
            body: BlocBuilder<LessonCubit, DataState>(
              builder: (context, state) {
                if (state is DataLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is DataLoaded) {
                  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
                  return Column(
                    children: [
                      Container(
                        height: 0.2,
                        color: isDarkMode
                            ? const Color.fromARGB(78, 255, 255, 255)
                            : const Color.fromARGB(80, 33, 149, 243),
                      ),
                      Expanded(
                        child: Container(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          padding: const EdgeInsets.only(right: 8.0, left: 8),
                          child: ListView.builder(
                            itemCount: state.data.length,
                            itemBuilder: (context, index) {
                              return Column(
                                children: [
                                  Align(
                                      alignment: index % 2 == 0
                                          ? Alignment.centerLeft
                                          : Alignment.centerRight,
                                      child: Padding(
                                        padding: index % 2 == 0
                                            ? const EdgeInsets.only(
                                                left: 45.0, bottom: 10, top: 10)
                                                : const EdgeInsets.only(right: 47.0,bottom: 10,top: 10),
                                        child: InkWell(
                                          onTap: () {
                                            state.data[index]['status'] != '0'
                                                ? Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                        builder: (context) => Lecture(
                                                            lessonTitle: state.data[index]['LessonTitle'],
                                                            textContent: state.data[index]['TextContent'],
                                                            videoLink: state.data[index]['VideoLink'],
                                                            lessonId: state.data[index]['LessonID'],
                                                            state: state.data[index]['status'],
                                                            sectionId: sectionId,
                                                            sectionName:sectionName,
                                                            )
                                                      )
                                                ): Container();
                                            boxData!.put("LessonID",state.data[index]['LessonID']);
                                            state.data[index]['LessonID'] ==state.data[state.data.length -1]['LessonID']
                                                ? boxData!.put("LessonIdNext", "00")
                                                : boxData!.put("LessonIdNext",state.data[index + 1]['LessonID']);
                                          },
                                          child: MapCard(state: state.data[index]['status'],),
                                        ),
                                      )),
                                      index == state.data.length - 1
                                      ? const SizedBox(
                                          height: 10,
                                        )
                                      : CustomPaint(
                                          size: const Size(200, 100),
                                          painter: index % 2 == 0
                                              ? CurveOnLeft(int.parse(state.data[index]['status']))
                                              : CurveOnRight(int.parse(state.data[index]['status'])),
                                        ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                } else if (state is DataError) {
                  return Center(child: Text('Error: ${state.message}'));
                } else {
                  return const Center(child: Text('Something went wrong!'));
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}