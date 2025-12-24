import 'dart:async';
import 'package:flutter_application_4/Server/api_service.dart';
import 'package:flutter_application_4/bloc/Chat/Chat/Chat_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/material.dart';

// Cubit Class
class ChatLoadedCubit extends Cubit<ChatState> {
  ScrollController scrollController = ScrollController();
  bool _initialScrollDone = true; // متغير لتتبع التمرير الأولي

  StreamSubscription? _subscription;

  ChatLoadedCubit() : super(ChatLoadingaa());

  Future<void> cahtView(String groupID) async {
    try {
      final response = await http.post(
        Uri.parse("${URL}chat/conversation_data.php?m=1"),
        body: {
          'GroupID': groupID.toString(),
        },
      );
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('Data loaded successfully: $data');
        emit(ChatLoaded(data));
        if (_initialScrollDone) {
          scrollToBottom();
          _initialScrollDone = false;
        }
      } else {
        print('Failed to get data with status code: ${response.statusCode}');
        emit(DataError('Failed to GetData.'));
      }
    } catch (e) {
      print('Failed to connect: $e');
      emit(DataError('Failed to connect.'));
    }
  }

  void scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 5),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> UPDATE_Message_Status(String idUser, String groupID) async {
    try {
      print(groupID);
       print(idUser);
      await http.post(
        Uri.parse("${URL}chat/conversation_data.php?m=2"),
        body: {
          'GroupID': groupID,
          'user_id': idUser,
        },
      );
    } catch (e) {
      print('Failed to connect: $e');
      emit(DataError('Failed to connect.'));
    }
  }

  Future<void> cahtSend(String groupID, String senderId, String massge) async {
    try {
      print(senderId);
      // ignore: unused_local_variable
      final response = await http.post(
        Uri.parse("${URL}chat/conversation_data.php?m=3"),
        body: {
          'GroupID': groupID,
          'Sender_id': senderId,
          'Massge': massge,
        },
      );
      scrollToBottom();
    } catch (e) {
      print('Failed to send message: $e');
    }
  }

  void startAutoRefresh(String GroupID) {
    _subscription?.cancel(); // تأكد من عدم وجود Stream سابق
    _subscription = Stream.periodic(const Duration(seconds: 5))
        .asyncMap((_) => cahtView(GroupID))
        .listen((_) {});
  }

  // إيقاف التحديث التلقائي
  void stopAutoRefresh() {
    _subscription?.cancel();
  }

  @override
  Future<void> close() {
    stopAutoRefresh(); // إيقاف التحديث عند إغلاق Cubit
    return super.close();
  }
}
