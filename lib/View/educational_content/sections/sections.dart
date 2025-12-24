import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/educational_content/sections/actual_page.dart';
import 'package:flutter_application_4/View/educational_content/sections/waiting_page.dart';

import 'package:flutter_application_4/View/profile/no_concte/no_concte.dart';
import 'package:flutter_application_4/bloc/Data/cubit/catgory_cubit.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';


class Sections extends StatelessWidget {
  const Sections({super.key});

  @override
  Widget build(BuildContext context) {
   
    final cubit = context.read<CatgoryCubit>();
    cubit.dataCatgorys("${boxData!.get("userId")}", boxData!.get("LanguageID"));

    if (boxData!.get("DegreeSum") == null) {
      boxData!.put("DegreeSum", "0");
    }
    List<String> images = ["1.png", "2.png", "3.jpg", "4.jpg", "5.png"];
   
    return BlocConsumer<CatgoryCubit, DataState>(
      listener: (context, state) {},
      builder: (context, state) {
        if (state is DataLoading) {
          return Skeletonizer(
            enabled: true,
            child: Scaffold(
              appBar: buildAppBar(context),
              body: buildSkeletonBody(context),
            ),
          );
        } else if (state is DataLoadedhome) {
           ScaffoldBuilder builder = ScaffoldBuilder(state, images, context);
    return builder.buildScaffold();
          
          
        } else if (state is DataError) {
          final isDarkMode = Theme.of(context).brightness == Brightness.dark;
          return NoConcte(isDarkMode: isDarkMode,padding: 4,);
        } else {
          return Center(child: Column(
            children: [
              Center(
                    child: Image.asset(
                      "assets/imiges/no_network/noConct.png",
                      height: 250,
                      width: 250,
                    ),
                  ),
                   const Text('يبدو أنك غير متصل!'),
                   const Text("اتصل بالإنترنت لرؤية ملفك الشخصي")
            ],
          ));
        }
      },
    );
  }
}