import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_application_4/View/welcoming_page/splash_screen.dart';
import 'package:flutter_application_4/bloc/Chat/Chat/Chat_cubit.dart';
import 'package:flutter_application_4/bloc/Chat/GrupChat/GrupChat_cubit.dart';
import 'package:flutter_application_4/bloc/Data/cubit/catgory_cubit.dart';
import 'package:flutter_application_4/bloc/Data/cubit/language_cubit.dart';
import 'package:flutter_application_4/bloc/Data/cubit/lesson_cubit.dart';
import 'package:flutter_application_4/bloc/Data/profile_cubit.dart';
import 'package:flutter_application_4/bloc/Leaderboard/Leaderboard_cubit.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/edit_acont_cubit.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/login_cubit.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/register_cubit.dart';
import 'package:flutter_application_4/bloc/authentication/cubit/reset_password_cubit.dart';
import 'package:flutter_application_4/bloc/Quiz/Quiz_cubit.dart';
import 'package:flutter_application_4/bloc/Nav_Bar/nav_bar_cubit.dart';
import 'package:flutter_application_4/bloc/OpenAi/openAi_cubit.dart';
import 'package:flutter_application_4/bloc/image/image_cubit.dart';
import 'package:flutter_application_4/bloc/onboarding/onbboarding_cubit.dart';
import 'package:flutter_application_4/bloc/webview/web_view_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';



Box? boxData;
Future<Box> openhive(String boxName) async {
  if (!Hive.isBoxOpen(boxName)) {
    final dir = await getApplicationCacheDirectory();
    Hive.init(dir.path);
  }
  return await Hive.openBox(boxName);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
 
  boxData = await openhive('AppData');
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Color.fromRGBO(239, 246, 254, 0),
      systemNavigationBarDividerColor: Colors.cyan));
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NavBarCubit(LeaderboardCubit())),
        
        BlocProvider(create: (context) => ProfileCubit()),
        BlocProvider(create: (_) => CatgoryCubit()),
        BlocProvider(create: (_) => LessonCubit()),
        BlocProvider(create: (_)=>LanguageCubit()),
        BlocProvider(create: (context) => EditAcontCubit()),
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => RegisterCubit()),
        BlocProvider(create: (context) => ResetPasswordCubit()),
        // ResetPasswordCubit
        BlocProvider(
      create: (_) => OnboardingCubit(),),
        BlocProvider(create: (_) => ChatCubit()),
        BlocProvider(
          create: (_) => QuizCubit(),
        ),
        BlocProvider(create: (_) => LeaderboardCubit()),
        BlocProvider(create: (_) => GrupChatLoadedCubit()),
        BlocProvider(create: (_) => ChatLoadedCubit()),
        BlocProvider(create: (_) => ImageGetCubit()),
        BlocProvider(
          create: (_) => WebViewCubit(),
        )
      ],
      child: Directionality(
            textDirection: TextDirection.rtl,
            child: MaterialApp(
              theme: ThemeData(
                brightness: Brightness.light,
                primaryColor: LightColors.primaryColor,
                cardColor: const Color.fromRGBO(239, 246, 255, 0.479),
                scaffoldBackgroundColor: LightColors.backgroundColor,
                bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                  backgroundColor: Color.fromRGBO(239, 246, 255, 0.308),
                ),
                textTheme: const TextTheme(
                  titleLarge: TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: Color.fromRGBO(26, 78, 131, 1),
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                  displayLarge: TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: Color.fromRGBO(21, 66, 112, 1),
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                  bodyLarge: TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: Color.fromRGBO(21, 66, 112, 1),
                      fontSize: 15,
                      height: 2),
                ),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color.fromRGBO(239, 246, 254, 1),
                  titleTextStyle:
                      TextStyle(color: LightColors.textColor, fontSize: 20),
                ),
                buttonTheme: const ButtonThemeData(
                  buttonColor: LightColors.primaryColor,
                  textTheme: ButtonTextTheme.primary,
                ),
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                cardColor: const Color.fromRGBO(25, 58, 89, 1),
                primaryColor: const Color.fromARGB(255, 26, 141, 199),
                scaffoldBackgroundColor: const Color.fromRGBO(22, 34, 46, 1),
                bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                    backgroundColor: Color.fromARGB(255, 32, 56, 75)),
                textTheme: const TextTheme(
                  titleLarge: TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: DarkColors.textColor,
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                  displayLarge: TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: DarkColors.textColor,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                  bodyLarge: TextStyle(
                      fontFamily: 'Lyon Arabic Display',
                      color: DarkColors.textColor,
                      fontSize: 15),
                ),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color.fromRGBO(22, 34, 46, 1),
                  titleTextStyle:
                      TextStyle(color: DarkColors.textColor, fontSize: 20),
                ),
                buttonTheme: const ButtonThemeData(
                  buttonColor: Color.fromARGB(255, 18, 164, 236),
                  textTheme: ButtonTextTheme.primary,
                ),
              ),
              themeMode: ThemeMode.system,
              debugShowCheckedModeBanner: false,
              title: 'Code Time',
              home: SplashScreen(),
            ),
          )
      
    );
  }
}


class LightColors {
  static const Color primaryColor = Colors.blue;
  static const Color backgroundColor = Color.fromARGB(255, 249, 253, 255);
  static const Color textColor = Colors.black;
}

class DarkColors {
  static const Color primaryColor = Colors.blueGrey;
  static const Color backgroundColor = Colors.black;
  static const Color textColor = Colors.white;
}
