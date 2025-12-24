
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_4/widget/massage.dart';
import 'package:flutter_application_4/bloc/Chat/Chat/Chat_cubit.dart';
import 'package:flutter_application_4/bloc/Chat/Chat/Chat_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/widget/chat_input_field.dart';
import 'package:flutter_application_4/widget/image_sercl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ChatRoomPageq extends StatelessWidget {
  final String nameChat;
  final String grupId;
  final Uint8List imagea;
  const ChatRoomPageq(
      {super.key, required this.nameChat, required this.grupId, required this.imagea});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ChatLoadedCubit>(
      create: (context) {
        final cubit = ChatLoadedCubit();
        cubit.cahtView(grupId);
        cubit.startAutoRefresh(grupId);
        cubit.UPDATE_Message_Status("${boxData!.get("userId")}", grupId);
        return cubit;
      },
      child: ChatRoom(
        grupId: grupId,
        nameChat: nameChat,
        imagea: imagea,
      ),
    );
  }
}

class ChatRoom extends StatelessWidget {
  final String nameChat;
  final String grupId;
  final Uint8List imagea;
  ChatRoom({super.key, required this.nameChat, required this.grupId, required this.imagea});
  final TextEditingController massge = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
            appBar: AppBar(
              elevation: 0,
              backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
              leadingWidth: 200,
              leading: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back_sharp, color: Colors.blue),
                  ),
                  Images(45, 45, false, imageMemory: imagea),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    nameChat,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Colors.blue),
                  )
                ],
              ),
              actions: [
                IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_vert_outlined,
                        color: Colors.blue))
              ],
            ),
            body: Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Column(
                children: [
                  Container(
                    height: 0.2,
                    color: isDarkMode
                        ? const Color.fromARGB(78, 255, 255, 255)
                        : const Color.fromARGB(80, 33, 149, 243),
                  ),
                  Expanded(
                    child: BlocBuilder<ChatLoadedCubit, ChatState>(
                      builder: (context, state) {
                        if (state is ChatLoadingaa) {
                          return Skeletonizer(
                            enabled: true,
                            child: Container(
                              color: const Color.fromRGBO(239, 246, 254, 0.3),
                            ),
                          );
                        } else if (state is ChatLoaded) {
                          return ListView.builder(
                            reverse: false,
                            controller:
                                context.read<ChatLoadedCubit>().scrollController,
                            itemCount: state.queryData.length,
                            itemBuilder: (context, index) {
                              Uint8List imagea = base64.decode(state.queryData[index]['Image']);
                              return Messages(
                                message: state.queryData[index]['Message'],
                                date: state.queryData[index]['Timestamp'],
                                isSent: state.queryData[index]['Sender_Id'] ==
                                        "${boxData!.get("userId")}"
                                    ? true
                                    : false,
                                image: imagea,
                                name: state.queryData[index]['name'],
                              );
                            },
                          );
                        } else if (state is DataError) {
                          return const Center(child: Text('Error:'));
                        } else {
                          return const Center(
                              child: Text('Something went wrong!'));
                        }
                      },
                    ),
                  ),
                  ChatInputField(
                    massge: massge,
                    isDarkMode: isDarkMode,
                    functiona: () {
                      final message = massge.text.trim();
                      if (message.isNotEmpty) {
                        BlocProvider.of<ChatLoadedCubit>(context).cahtSend(
                            grupId, "${boxData!.get("userId")}", message);
                        massge.clear();
                      }
                    },
                  ),
                ],
              ),
            )));
  }}