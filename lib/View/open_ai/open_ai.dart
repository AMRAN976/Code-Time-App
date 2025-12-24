import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_4/widget/massage.dart';
import 'package:flutter_application_4/bloc/OpenAi/openAi_cubit.dart';
import 'package:flutter_application_4/bloc/OpenAi/openAi_state.dart';
import 'package:flutter_application_4/main.dart';
import 'package:flutter_application_4/model/openAi_model.dart';

import 'package:flutter_application_4/widget/chat_input_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BotView extends StatelessWidget {
  final TextEditingController _userMessage = TextEditingController();
  final List<Message> _messages = [];

  BotView({super.key});
   image(String image)async{
    var initialImage =await rootBundle.load(image);
    Uint8List initialImageUint =initialImage.buffer.asUint8List();
    return initialImageUint;
  }
   
  @override

  Widget build(BuildContext context) {
    
    Uint8List imageMy=base64.decode(boxData!.get("Image"));
    Uint8List imageAi=base64.decode(boxData!.get("ImageAi"));
    Uint8List imageErle;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title:const Text(
            "المساعد الذكي",
            style: TextStyle(
              fontFamily: 'Lyon Arabic Display',
              color: Color.fromRGBO(48, 128, 217, 1),
              fontSize: 22,
              fontWeight: FontWeight.w400,
            ),
          ),
          elevation: 0.1,
          backgroundColor:Theme.of(context).appBarTheme.backgroundColor,
         automaticallyImplyLeading: false,
          leading: 
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  icon:const Icon(Icons.close, color: Color.fromRGBO(48, 128, 217, 1)),
                  onPressed: () {
                    Navigator.pop(context);
                  },
               )
            ),
        ),
        body: BlocConsumer<ChatCubit, ChatState>(listener: (context, state) {
          if (state is ChatSuccess) {
            final botMessage = Message(
              isUser: false,
              message: state.botResponse,
              date: DateTime.now(),
            );
            _messages.removeWhere((msg) => msg.message == "loading...");
            _messages.add(botMessage);
          } else if (state is ChatError) {
            _messages.removeWhere((msg) => msg.message == "loading...");
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error)),
            );
          }
        }, builder: (context, state) {
          final isDarkMode = Theme.of(context).brightness == Brightness.dark;
          return Column(
            children: [
              Container(
                  height: 0.3,
                  color: isDarkMode
                      ? const Color.fromARGB(78, 255, 255, 255)
                      : const Color.fromARGB(80, 33, 149, 243),
                ),
              Expanded(
                child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final message = _messages[index];
                            if (message.message == "loading...") {
                              return const Center(child: CircularProgressIndicator());
                            }
                            imageErle=message.isUser?imageMy:imageAi;
                            return Messages(
                              isSent: message.isUser,
                              message: message.message,
                              date:(message.date).toString(),
                              image:imageErle,
                              name: message.isUser?boxData!.get("name"):"AI",
                            );
                          },
                        ),
                      ),
                      ChatInputField(
                    massge: _userMessage, 
                    isDarkMode: isDarkMode, 
                    functiona: () {
                        final userMessage = Message(
                                isUser: true,
                                message: _userMessage.text,
                                date: DateTime.now(),
                              );
                              _messages.add(userMessage);
                              _messages.add(Message(
                                isUser: false,
                                message: "loading...",
                                date: DateTime.now(),

                              ));
                              context.read<ChatCubit>().sendMessage(_userMessage.text);
                              _userMessage.clear();
                          },
                        ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}