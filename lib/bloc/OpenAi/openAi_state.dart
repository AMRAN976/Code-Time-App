

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatSuccess extends ChatState {
  final String userMessage;
  final String botResponse;

  ChatSuccess(this.userMessage, this.botResponse);
}

class ChatError extends ChatState {
  final String error;

  ChatError(this.error);
}
