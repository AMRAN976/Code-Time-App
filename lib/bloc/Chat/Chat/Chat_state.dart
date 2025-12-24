
// Cubit States
abstract class ChatState {}

class ChatLoadingaa extends ChatState {}

class ChatLoaded extends ChatState {
  final List<dynamic> queryData;
  
  ChatLoaded(this.queryData,);
}

class DataError extends ChatState {
  final String message;

  DataError(this.message);
}