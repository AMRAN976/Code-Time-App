import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/View/educational_content/lectures/quiz_page.dart';
import 'package:flutter_application_4/View/educational_content/lectures/textual_content.dart';
import 'package:flutter_application_4/View/educational_content/lectures/visible_content.dart';
import 'package:flutter_application_4/View/educational_content/sections/section_map/section_map.dart';
import 'package:flutter_application_4/View/open_ai/open_ai.dart';
import 'package:flutter_application_4/utils/youtube_helpers.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import 'package:flutter_application_4/widget/TabBar.dart';

import '../../../main.dart';

class Lecture extends StatelessWidget {
  final String lessonTitle;
  final String textContent;
  final String videoLink;
  final String lessonId;
  final String state;
  final String sectionId;
  final String sectionName;

  const Lecture(
      {super.key,
      required this.lessonTitle,
      required this.textContent,
      required this.videoLink,
      required this.lessonId,
      required this.state,
      required this.sectionId, required this.sectionName});
imageAi() async {
     var initialImage =
     await rootBundle.load("assets/imiges/sectionspictures/AI.png");
     Uint8List initialImageUint =
     initialImage.buffer.asUint8List();
      var imge = base64.encode(initialImageUint);
     boxData!.put("ImageAi", imge);
    }
 
  @override
  Widget build(BuildContext context) {
       imageAi();
    String video = extractYoutubeVideoId(videoLink);
    final YoutubePlayerController controller = YoutubePlayerController(
      initialVideoId: video, // استخدام VideoLink المقدمة كمعامل
      params: const YoutubePlayerParams(
        autoPlay: false,
        showControls: true,
        showFullscreenButton: true,
      ),
    );
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => SectionMap(
                              sectionId: sectionId,
                              sectionName: sectionName,
                            )));
              },
              icon: const Icon(Icons.close,
                  color: Color.fromRGBO(48, 128, 217, 1)),
            ),
            centerTitle: true,
            title: Text(
              lessonTitle,
              style:const TextStyle(
                fontFamily: 'Lyon Arabic Display',
                color: Color.fromRGBO(48, 128, 217, 1),
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
            elevation: 0.1,
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          ),
          body: Column(
            children: [
              Container(
                height: 0.2,
                color: isDarkMode
                    ? const Color.fromARGB(78, 255, 255, 255)
                    : const Color.fromARGB(80, 33, 149, 243),
              ),
              const SizedBox(
                height: 5,
              ),
              PreferredSize(
                preferredSize: const Size.fromHeight(40),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  child: Container(
                    height: 40,
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                      color: Color.fromRGBO(226, 238, 252, 1),
                    ),
                    child: const TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Color.fromRGBO(48, 128, 217, 1),
                      indicator: BoxDecoration(
                        color: Color.fromRGBO(48, 128, 217, 1),
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      labelColor: Colors.white,
                      unselectedLabelColor: Color.fromRGBO(48, 128, 217, 1),
                      tabs: [
                        TabItem(title: 'نص', count: Icons.text_snippet_rounded),
                        TabItem(title: 'فيديو', count: Icons.video_collection),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: TabBarView(
                    children: [
                      TextualContent(isDarkMode: isDarkMode, lessonTitle: lessonTitle, textContent: textContent),
                      VisibleContent(controller: controller),
                    ],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(left:15,right: 15 ,bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ButtonCodeTime(
                          functiona: () {
                            Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const QuizPage()));
                          },
                          title: 'أختبر نفسك',
                          height: 50,
                          width: 190,
                        ),
                
                MaterialButton(
                  
                  onPressed: () {
                    
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => BotView()));
                  },
                  child: Container(
                    height: 50,
                    width: 80,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                    ),
                    child: Center(
                      child: SizedBox(
                        height: 50,
                        width: 50,
                        child: ClipOval(
                          child: Image.asset(
                            'assets/imiges/sectionspictures/AI.png',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}