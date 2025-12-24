import 'package:flutter/material.dart';
import 'package:flutter_application_4/View/chat/grup/group_display_row.dart';
import 'package:flutter_application_4/View/profile/no_concte/no_concte.dart';
import 'package:flutter_application_4/bloc/Chat/GrupChat/GrupChat_cubit.dart';
import 'package:flutter_application_4/bloc/Chat/GrupChat/GrupChat_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ChatGrupPage extends StatelessWidget {
  const ChatGrupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GrupChatLoadedCubit>(
      create: (context) {
        final cubit = GrupChatLoadedCubit();
        cubit.GrupView("${boxData!.get("userId")}");
        cubit.startAutoRefresh("${boxData!.get("userId")}");
        return cubit;
      },
      child: const ChatGrup(),
    );
  }
}

class ChatGrup extends StatelessWidget {
  const ChatGrup({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "شات الدردشة",
            style: TextStyle(
              fontFamily: 'Lyon Arabic Display',
              color: Color.fromRGBO(48, 128, 217, 1),
              fontSize: 17,
              fontWeight: FontWeight.w400,
            ),
          ),
          automaticallyImplyLeading: false,
          elevation: 0,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          actions: const [
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.chat_outlined,
                color: Color.fromRGBO(48, 128, 217, 1),
              ),
            )
          ],
        ),
        body: BlocBuilder<GrupChatLoadedCubit, GrupChatState>(
            builder: (context, state) {
          if (state is GrupChatLoadingaa) {
            return Skeletonizer(
              enabled: true,
              child: Scaffold(
                body: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    child: ListView.builder(
                      itemCount: 12,
                      itemBuilder: (context, index) {
                        return GroupDisplayRow(context, false, "test", "test",
                            "2025-01-10 00:00:00", "0", "1",
                            image: "test");
                      },
                    )),
              ),
            );
          } else if (state is GrupChatLoaded) {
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
                      child: ListView.builder(
                        itemCount: state.queryData.length,
                        itemBuilder: (context, index) {
                          return GroupDisplayRow(
                            context,
                            true,
                            state.queryData[index]['GroupTitle'],
                            state.queryData[index]['latest_message_content'] ??"",
                            state.queryData[index]['latest_message_time'] ?? "",
                            state.queryData[index]['DegreeSum'] ?? "",
                            state.queryData[index]['GroupChatsID'],
                            image: state.queryData[index]['GroupImage'],
                          );
                        },
                      )),
                ),
              ],
            );
          } else if (state is DataError) {
            Theme.of(context).brightness == Brightness.dark;
            return NoConcte(
              isDarkMode: isDarkMode,
              padding: 7,
            );
          } else {
            return const Center(child: Text('Something went wrong!'));
          }
        }
      )
    );
  }
}