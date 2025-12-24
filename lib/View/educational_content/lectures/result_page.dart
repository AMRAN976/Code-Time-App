import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/educational_content/sections/section_map/section_map.dart';
import 'package:flutter_application_4/bloc/Data/cubit/lesson_cubit.dart';


import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResultPage extends StatelessWidget {
  final int correctAnswers;
  final int totalQuestions;

  // ignore: use_key_in_widget_constructors
  const ResultPage(
      {required this.correctAnswers, required this.totalQuestions});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final cubit = context.read<LessonCubit>();
    if(correctAnswers>0){
    cubit.changeStateLessonID(
        "${boxData!.get("userId")}",
        boxData!.get("LanguageID"),
        boxData!.get("LessonID"),
        correctAnswers * 2,
        boxData!.get("LessonIdNext"),
        boxData!.get("sectionId"),context);}
        
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(

        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                const SizedBox(height: 140),
                CustomPaint(
                  painter: PieChartPainter(
                      correctAnswers, totalQuestions, 20, false),
                  child: Container(
                      height: 200,
                      width: 200,
                      margin: const EdgeInsets.only(top: 100),
                      child: Center(
                          child: Column(
                        children: [
                          SizedBox(
                            height: 100,
                            width: 100,
                            child: Image.asset(
                        
                              correctAnswers > totalQuestions / 2
                                  ? "assets/imiges/results/results1.png"
                                  : correctAnswers > totalQuestions / 3
                                      ? "assets/imiges/results/results2.png"
                                      : "assets/imiges/results/results3.png",
                              
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: isDarkMode
                        ? const Color.fromRGBO(15, 46, 110, 1): Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '${correctAnswers * 10}xp / ${totalQuestions * 10}xp',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 15),
                            ), //$correctAnswers / $totalQuestions
                          ),
                        ],
                      ))),
                ),
                Text(
                  correctAnswers > totalQuestions / 3
                      ? "تم أكمال الاختبار بنجاح"
                      : "حاول مجددًا",
                  style: TextStyle(
                      color: isDarkMode
                          ? Colors.white
                          : const Color.fromRGBO(15, 46, 110, 1),
                      fontSize: 24,
                      fontFamily: 'Lyon Arabic Display',
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(
                  height: 25,
                ),
                Text(
                  correctAnswers > totalQuestions / 2
                      ? "لقد أكملت الاختبار بنجاح مدهش واصل رحلتك في التعلم"
                      : correctAnswers > totalQuestions / 3
                          ? "لقد أكملت الإختبار بدرجة رائعة واصل رحلتك في التعلم"
                          : "يرجى إعادة المحاولة",
                  style: TextStyle(
                    color: isDarkMode
                        ? Colors.white
                        : const Color.fromRGBO(15, 46, 110, 1),
                    fontSize: 15,
                    fontFamily: 'Lyon Arabic Display',
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(
                  height: 140,
                ),
                Container(
                  height: 70,
                  width: 360,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "عدد الـأسـئـلـة",
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Text(
                              "درجة السؤال",
                              style: Theme.of(context).textTheme.bodyLarge,
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 40,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 8,
                          bottom: 8,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "$correctAnswers",
                              style:  TextStyle(
                                  color:isDarkMode
                                  ? Colors.white
                                  : const Color.fromRGBO(15, 46, 110, 1),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15),
                            ),
                             Text(
                              "x2",
                              style: TextStyle(
                                  color: isDarkMode
                                   ? Colors.white
                                   : const Color.fromRGBO(15, 46, 110, 1),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(1.0),
                        child: Container(
                          color: Colors.blue,
                          width: 1,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "المجموع",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: correctAnswers > totalQuestions / 2
                                      ? const Color.fromARGB(255, 230, 199, 28)
                                      : correctAnswers > totalQuestions / 3
                                          ? const Color.fromRGBO(
                                              214, 226, 231, 1)
                                          : const Color.fromARGB(
                                              255, 230, 102, 28),
                                  fontSize: 14),
                            ),
                            Text(
                              "${correctAnswers * 2} XP",
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: isDarkMode
                                      ? Colors.white
                                      : const Color.fromRGBO(15, 46, 110, 1),
                                  fontSize: 15),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                ButtonCodeTime(
                  height: 55,
                  width: 360,
                  title: "الإنتقال الى الدرس التالي",
                  functiona: () {
                     Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>  SectionMap(
                                    sectionId: boxData!.get("sectionId"),
                                    sectionName: boxData!.get("sectionName"),
                                  )));
                  },
                ),
               
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class PieChartPainter extends CustomPainter {
  final int correctAnswers;
  final int totalQuestions;
  final double sizeStrok;
  final bool isProfile;
  PieChartPainter(
      this.correctAnswers, this.totalQuestions, this.sizeStrok, this.isProfile);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = sizeStrok;

    final correctSweepAngle = (correctAnswers / totalQuestions) * 360;
    final incorrectSweepAngle = 360 - correctSweepAngle;

    paint.color = isProfile
        ? Colors.blue
        : sizeStrok != 6
            ? correctAnswers > totalQuestions / 2
                ? const Color.fromARGB(255, 230, 199, 28)
                : correctAnswers > totalQuestions / 3
                    ? const Color.fromRGBO(214, 226, 231, 1)
                    : Color.fromARGB(255, 136, 184, 240)
            : Colors.black87;
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2),
      -90 * 3.14159 / 180,
      correctSweepAngle * 3.14159 / 180,
      false,
      paint,
    );

    paint.color = Color.fromARGB(123, 236, 238, 248);
    canvas.drawArc(
      Rect.fromCircle(
          center: Offset(size.width / 2, size.height / 2),
          radius: size.width / 2),
      (-90 + correctSweepAngle) * 3.14159 / 180,
      incorrectSweepAngle * 3.14159 / 180,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
