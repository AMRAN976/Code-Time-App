
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/educational_content/language/code_editor.dart';
import 'package:flutter_application_4/View/profile/no_concte/no_concte.dart';

import 'package:flutter_application_4/bloc/Data/cubit/language_cubit.dart';
import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void customShowBottomSheet(BuildContext context,bool isChange) { // قم بإزالة الشرطة السفلية من اسم الدالة
  final cubit = context.read<LanguageCubit>();
  cubit.selectionLanguage();
  Uint8List imeg;
  showModalBottomSheet(
    backgroundColor: Colors.transparent,
    context: context,
    builder: (BuildContext context) {
      return Stack(
        alignment: Alignment.topCenter,
        children: <Widget>[
          Container(
            width: 50,
            height: 10,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          BlocBuilder<LanguageCubit, DataState>(
            builder: (context, state) {
              if (state is DataLoading) {
                return Container(
                  height: MediaQuery.of(context).size.height * 0.8,
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.only(top: 30),
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: const Center(child: CircularProgressIndicator()),
                );
              } else if (state is DataLoaded) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.only(top: 30),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3, // عدد الأعمدة
                          crossAxisSpacing: 8.0, // التباعد بين الأعمدة
                          mainAxisSpacing: 10.0, // التباعد بين الصفوف
                        ),
                        itemCount: state.data.length,
                        itemBuilder: (context, index) {
                           imeg = base64.decode(state.data[index]['language_imeg']);
                          return Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  if (isChange==true){
                                    boxData?.put('LanguageID',state.data[index]['LanguageID']) ;
                                    boxData?.put('languageName',state.data[index]['LanguageName']);
                                    Navigator.pop(context);
                                    }else{
                                      Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    WebviewPage(
                                                      url: state.data[index]
                                                          ['LanguageEdtor'],
                                                      name: state.data[index]
                                                          ['LanguageName'],
                                                    )));
                                    } 
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.blue, width: 1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Image.memory(
                                    imeg,
                                    height: 70,
                                    width: 70,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                "${state.data[index]['LanguageName']}",
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontFamily: 'Lyon Arabic Display',
                                  color: Color.fromRGBO(24, 55, 88, 1),
                                  fontWeight: FontWeight.w400,
                                ),
                              )
                            ],
                          );
                        },
                        shrinkWrap: true, // تفعيل ShrinkWrap
                        physics: ScrollPhysics(), // تفعيل ScrollPhysics للتمرير
                      ),
                    ),
                  ),
                );
              } else {
               var isDarkMode = Theme.of(context).brightness == Brightness.dark;
                return Container(
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    color: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: Center(
                    child: NoConcte(
                      isDarkMode: isDarkMode,
                      padding: 20,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      );
    },
  );
}

