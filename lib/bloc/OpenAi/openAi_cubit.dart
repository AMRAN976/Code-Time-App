import 'package:bloc/bloc.dart';
import 'package:flutter_application_4/bloc/OpenAi/openAi_state.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  static const apiKey = "AIzaSyDUgm5BOm6YXHNADD3NJMjnbcN9W-o-vbg";
  final model = GenerativeModel(model: 'gemini-1.5-pro', apiKey: apiKey);

  Future<void> sendMessage(String message) async {
    emit(ChatLoading());
    
    final content = [Content.text(message)];
    try {
      final response = await model.generateContent(content);
      emit(ChatSuccess(message, response.text ?? ""));
    } catch (e) {
      emit(ChatError("Failed to generate response: $e"));

    }
  }
}
