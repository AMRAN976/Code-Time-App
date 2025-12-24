
import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/welcoming_page/my_home_page.dart';

import 'package:flutter_application_4/bloc/Data/data_state.dart';
import 'package:flutter_application_4/bloc/Data/cubit/language_cubit.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Selection extends StatelessWidget {
  final String? email;
  const Selection({super.key, this.email});
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LanguageCubit()..selectionLanguage(),
      child: Scaffold(
        body: BlocBuilder<LanguageCubit, DataState>(
          builder: (context, state) {
            if (state is DataLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DataLoaded) {
              return Container(
                color: Theme.of(context).scaffoldBackgroundColor,
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 70,
                    ),
                    Expanded(
                        flex: 1,
                        child: Center(
                            child: Text(
                      "ما هي اللغة التي تريد تعلمها ؟",
                      style: Theme.of(context).textTheme.titleLarge,
                    ))),
                    Expanded(
                      flex: 7,
                      child: ListView.builder(
                        itemCount: state.data.length,
                        itemBuilder: (context, index) {
                          Uint8List image = base64.decode(state.data[index]['language_imeg']);
                          return Column(
                            children: [
                              Container(
                                height: 80,
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(8))),
                                child: InkWell(
                                  onTap: () {
                                    boxData?.put('LanguageID', state.data[index]['LanguageID']);
                                    boxData?.put('languageName', state.data[index]['LanguageName']);
                                    boxData?.put('IsLogin', "true");
                                    Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => MyHomePage()));
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.memory(image, height: 35, width: 35,),
                                        Text(
                                          "${state.data[index]['LanguageName']}",
                                          style: Theme.of(context).textTheme.bodyLarge,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              index != 9
                                  ? const SizedBox(height: 20)
                                  : const SizedBox(height: 10)
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            } else if (state is DataError) {
              return Center(child: Text(state.message));
            }
            return Container();
          },
        ),
      ),
    );
  }
}
